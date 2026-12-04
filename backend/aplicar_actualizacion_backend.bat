@echo off
cd /d "%~dp0"
echo Aplicando actualizacion del backend...
for /r %%f in (*.java.nuevo) do move /y "%%f" "%%~dpnf" >nul
echo Listo. Ya puedes cerrar esta ventana y reiniciar el backend.
pause
(goto) 2>nul & del "%~f0"
