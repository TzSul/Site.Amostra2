@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo [ERRO] Node.js nao encontrado no PATH.
  echo Instale o Node.js LTS em https://nodejs.org/ e execute este arquivo novamente.
  pause
  exit /b 1
)

echo ========================================
echo   Aurora Café - servidor local
echo ========================================
echo.
echo Instalando dependencias ^(npm install^)...
call npm install
if errorlevel 1 (
  echo.
  echo [ERRO] Falha ao instalar dependencias.
  pause
  exit /b 1
)

echo.
echo Servidor: http://localhost:3000
echo Pressione Ctrl+C para encerrar.
echo.
call npm start

endlocal
