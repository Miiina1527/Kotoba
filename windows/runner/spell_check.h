#ifndef RUNNER_SPELL_CHECK_H_
#define RUNNER_SPELL_CHECK_H_

#include <flutter/binary_messenger.h>
#include <flutter/method_channel.h>
#include <flutter/standard_method_codec.h>

#include <memory>

class SpellCheckChannel {
 public:
  explicit SpellCheckChannel(flutter::BinaryMessenger* messenger);

 private:
  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> channel_;
};

#endif
