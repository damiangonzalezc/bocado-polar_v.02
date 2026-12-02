@echo off
REM Instala dependencias y ejecuta las pruebas con cobertura (Vitest).
REM El resultado tambien queda guardado en pruebas_resultado.txt
cd /d "%~dp0"
set NO_COLOR=1
set FORCE_COLOR=0
echo Instalando dependencias (npm install)...
call npm install > pruebas_resultado.txt 2>&1
echo Ejecutando pruebas con cobertura...
call npx vitest run --coverage >> pruebas_resultado.txt 2>&1
echo FIN >> pruebas_resultado.txt
type pruebas_resultado.txt
pause
