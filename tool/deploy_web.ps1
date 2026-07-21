# SotongCar Web Deploy Script (Windows PowerShell)
# 앞 단계 실패 시 배포를 중단합니다.

$ErrorActionPreference = "Stop"
Set-Location (Split-Path -Parent $PSScriptRoot)

Write-Host "==> flutter pub get"
flutter pub get
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "==> dart format ."
dart format .
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "==> content validation"
dart run tool/validate_content.dart
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "==> flutter analyze"
flutter analyze
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "==> flutter test"
flutter test
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "==> flutter build web --release"
flutter build web --release
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "==> firebase deploy --only hosting"
firebase deploy --only hosting --project sotong-car
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "Deploy completed."
