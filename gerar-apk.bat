@echo off
cd /d "%~dp0"
if not exist "%~dp0android\signing\financas.keystore" (
  echo A chave de assinatura nao esta nesta maquina: android\signing\financas.keystore
  echo Copie a pasta android\signing da maquina onde o APK era gerado e rode de novo.
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0android\build.ps1" > "%~dp0gerar-apk.log" 2>&1
echo Codigo de saida: %ERRORLEVEL% >> "%~dp0gerar-apk.log"