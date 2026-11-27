#include "spell_check.h"

#include <Windows.h>
#include <spellcheck.h>
#include <wrl/client.h>

#include <cstdint>
#include <string>
#include <vector>

#include "utils.h"

namespace {
using flutter::EncodableList;
using flutter::EncodableMap;
using flutter::EncodableValue;
using Microsoft::WRL::ComPtr;

bool ToUtf16(const std::string& input, std::wstring* output) {
  if (input.find('\0') != std::string::npos) return false;
  if (input.empty()) {
    output->clear();
    return true;
  }
  const int length = MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS,
                                        input.data(), static_cast<int>(input.size()),
                                        nullptr, 0);
  if (length <= 0) return false;
  output->resize(length);
  return MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS, input.data(),
                             static_cast<int>(input.size()), output->data(),
                             length) == length;
}

void HandleCheck(const flutter::MethodCall<EncodableValue>& call,
                 std::unique_ptr<flutter::MethodResult<EncodableValue>> result) {
  if (call.method_name() != "check") {
    result->NotImplemented();
    return;
  }
  const auto* args = std::get_if<EncodableMap>(call.arguments());
  if (!args) {
    result->Error("invalid_request", "Solicitud de corrector inválida.");
    return;
  }
  const auto language_it = args->find(EncodableValue("language"));
  const auto text_it = args->find(EncodableValue("text"));
  if (language_it == args->end() || text_it == args->end()) {
    result->Error("missing_input", "Faltan idioma o texto.");
    return;
  }
  const auto* language_utf8 = std::get_if<std::string>(&language_it->second);
  const auto* text_utf8 = std::get_if<std::string>(&text_it->second);
  if (!language_utf8 || !text_utf8 || language_utf8->size() > 128 ||
      text_utf8->size() > 65536) {
    result->Error("invalid_input", "Idioma o texto de corrector inválido.");
    return;
  }
  std::wstring language, text;
  if (!ToUtf16(*language_utf8, &language) || !ToUtf16(*text_utf8, &text) ||
      language.empty() || text.size() > 16384) {
    result->Error("text_limit", "El texto no es válido o supera 16384 caracteres.");
    return;
  }
  if (text.empty()) {
    result->Success(EncodableValue(EncodableList()));
    return;
  }
  ComPtr<ISpellCheckerFactory> factory;
  HRESULT hr = CoCreateInstance(__uuidof(SpellCheckerFactory), nullptr,
                                CLSCTX_INPROC_SERVER, IID_PPV_ARGS(&factory));
  if (FAILED(hr)) {
    result->Error("factory_failed", "No se pudo iniciar el corrector de Windows.");
    return;
  }
  BOOL supported = FALSE;
  hr = factory->IsSupported(language.c_str(), &supported);
  if (FAILED(hr)) {
    result->Error("dictionary_query_failed", "No se pudo consultar el diccionario de Windows.");
    return;
  }
  if (!supported && language.find(L'-') == std::wstring::npos) {
    wchar_t resolved[LOCALE_NAME_MAX_LENGTH] = {};
    if (ResolveLocaleName(language.c_str(), resolved, LOCALE_NAME_MAX_LENGTH)) {
      language = resolved;
      hr = factory->IsSupported(language.c_str(), &supported);
      if (FAILED(hr)) {
        result->Error("dictionary_query_failed", "No se pudo consultar el diccionario de Windows.");
        return;
      }
    }
  }
  if (!supported) {
    result->Error("unsupported", "No hay diccionario de Windows para el idioma de destino. Instálalo en la configuración de idioma de Windows.");
    return;
  }
  ComPtr<ISpellChecker> checker;
  hr = factory->CreateSpellChecker(language.c_str(), &checker);
  if (FAILED(hr)) {
    result->Error("dictionary_open_failed", "No se pudo abrir el diccionario de Windows.");
    return;
  }
  ComPtr<IEnumSpellingError> errors;
  hr = checker->Check(text.c_str(), &errors);
  if (FAILED(hr) || !errors) {
    result->Error("check_failed", "No se pudo revisar la ortografía en Windows.");
    return;
  }
  EncodableList spans;
  for (;;) {
    ComPtr<ISpellingError> error;
    hr = errors->Next(&error);
    if (FAILED(hr)) {
      result->Error("read_errors_failed", "No se pudieron leer los errores de ortografía.");
      return;
    }
    if (hr == S_FALSE || !error) break;
    ULONG start = 0, length = 0;
    CORRECTIVE_ACTION action = CORRECTIVE_ACTION_NONE;
    if (FAILED(error->get_StartIndex(&start)) || FAILED(error->get_Length(&length)) ||
        FAILED(error->get_CorrectiveAction(&action)) || length == 0 ||
        start > text.size() || length > text.size() - start) {
      result->Error("invalid_range", "El corrector devolvió un rango inválido.");
      return;
    }
    if (action == CORRECTIVE_ACTION_NONE) continue;
    if (spans.size() >= 256) {
      result->Error("too_many_errors", "El segmento tiene demasiados errores para revisarlo de una vez.");
      return;
    }
    EncodableList suggestions;
    if (action == CORRECTIVE_ACTION_GET_SUGGESTIONS) {
      ComPtr<IEnumString> alternatives;
      hr = checker->Suggest(text.substr(start, length).c_str(), &alternatives);
      if (FAILED(hr) || !alternatives) {
        result->Error("suggest_failed", "No se pudieron obtener sugerencias.");
        return;
      }
      while (suggestions.size() < 8) {
        LPOLESTR suggestion = nullptr;
        ULONG fetched = 0;
        hr = alternatives->Next(1, &suggestion, &fetched);
        if (FAILED(hr)) {
          result->Error("read_suggestions_failed", "No se pudieron leer las sugerencias.");
          return;
        }
        if (hr == S_FALSE || fetched == 0) break;
        const std::string value = Utf8FromUtf16(suggestion);
        CoTaskMemFree(suggestion);
        suggestions.emplace_back(value);
      }
    } else if (action == CORRECTIVE_ACTION_REPLACE) {
      LPWSTR replacement = nullptr;
      hr = error->get_Replacement(&replacement);
      if (FAILED(hr) || !replacement) {
        result->Error("read_replacement_failed", "No se pudo leer la corrección sugerida.");
        return;
      }
      suggestions.emplace_back(Utf8FromUtf16(replacement));
      CoTaskMemFree(replacement);
    } else if (action == CORRECTIVE_ACTION_DELETE) {
      suggestions.emplace_back(std::string());
    }
    spans.emplace_back(EncodableMap{
        {EncodableValue("start"), EncodableValue(static_cast<int32_t>(start))},
        {EncodableValue("length"), EncodableValue(static_cast<int32_t>(length))},
        {EncodableValue("suggestions"), EncodableValue(suggestions)},
    });
  }
  result->Success(EncodableValue(spans));
}
}  // namespace

SpellCheckChannel::SpellCheckChannel(flutter::BinaryMessenger* messenger)
    : channel_(std::make_unique<flutter::MethodChannel<EncodableValue>>(
          messenger, "kotoba/windows_spell_check",
          &flutter::StandardMethodCodec::GetInstance())) {
  channel_->SetMethodCallHandler(HandleCheck);
}
