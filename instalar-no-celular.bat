@echo off
cd /d "%~dp0"
rem Sem a chave original o celular recusa a atualizacao (e desinstalar apaga os dados). Nunca gerar uma chave nova aqui.
if not exist "%~dp0android\signing\financas.keystore" (
  echo A chave de assinatura nao esta nesta maquina: android\signing\financas.keystore
  echo Copie a pasta android\signing da maquina onde o APK era gerado e rode de novo.
  pause
  exit /b 1
)
echo Gerando o APK...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0android\build.ps1" > "%~dp0gerar-apk.log" 2>&1
if errorlevel 1 (
  echo Erro ao gerar o APK. Veja gerar-apk.log
  pause
  exit /b 1
)
echo Instalando no celular...
rem O adb nao abre caminhos com acento (ex.: Financas com cedilha): instala a partir de uma copia na pasta temporaria.
copy /y "%~dp0Financas.apk" "%TEMP%\Financas.apk" >nul
"%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" install -r "%TEMP%\Financas.apk"
pause