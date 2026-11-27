$ErrorActionPreference = 'Stop'

if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) {
    throw 'Flutter no esta disponible en PATH. Instala Flutter y ejecuta flutter doctor.'
}

Write-Host 'Creando scaffolding nativo Windows + Android (sin sobrescribir fuentes existentes)...'
flutter create --project-name kotoba --platforms windows,android .
if ($LASTEXITCODE -ne 0) { throw 'Fallo flutter create' }

Write-Host 'Descargando dependencias...'
flutter pub get
if ($LASTEXITCODE -ne 0) { throw 'Fallo flutter pub get' }

Write-Host 'Generando codigo de Drift...'
dart run build_runner build --delete-conflicting-outputs
if ($LASTEXITCODE -ne 0) { throw 'Fallo build_runner' }

Write-Host 'Verificando analisis estatico...'
flutter analyze
if ($LASTEXITCODE -ne 0) { Write-Warning 'Hay avisos/errores que revisar con flutter analyze.' }

Write-Host 'Ejecutando pruebas...'
flutter test
if ($LASTEXITCODE -ne 0) { throw 'Fallo flutter test' }

Write-Host 'Listo. Inicia Windows con: flutter run -d windows'
Write-Host 'Para Android: flutter devices; flutter run -d <device-id>'
