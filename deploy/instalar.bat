@echo off
title Instalador - Laboratorio Clinico
color 1F
cls

echo.
echo  ============================================
echo   LABORATORIO CLINICO - INSTALADOR
echo  ============================================
echo.

set INSTALL_DIR=%~dp0
set DB_NAME=laboratorio_cli
set DB_USER=postgres
set DB_PASS=PreventPg2026Local1
set PG_BIN=

:: Buscar PostgreSQL instalado
for %%v in (17 16 15 14) do (
    if exist "C:\Program Files\PostgreSQL\%%v\bin\psql.exe" (
        set PG_BIN=C:\Program Files\PostgreSQL\%%v\bin
        goto :found_pg
    )
)

echo.
echo  [ERROR] No se encontro PostgreSQL instalado.
echo  Por favor instale PostgreSQL 16 antes de continuar.
echo  Descarga: https://www.postgresql.org/download/windows/
echo.
echo  IMPORTANTE: Durante la instalacion de PostgreSQL use la
echo  contrasena: %DB_PASS%
echo.
pause
exit /b 1

:found_pg
echo  PostgreSQL encontrado en: %PG_BIN%
echo.

:: Establecer password
set PGPASSWORD=%DB_PASS%

:: Verificar si la BD ya existe
echo  Verificando base de datos...
"%PG_BIN%\psql.exe" -h 127.0.0.1 -U %DB_USER% -c "SELECT 1" -d %DB_NAME% >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo  La base de datos %DB_NAME% ya existe.
    echo.
    set /p RECREAR="  Desea recrearla? Se perderan datos actuales (S/N): "
    if /I "%RECREAR%"=="S" (
        echo  Eliminando base de datos existente...
        "%PG_BIN%\psql.exe" -h 127.0.0.1 -U %DB_USER% -c "DROP DATABASE %DB_NAME%;" >nul 2>&1
    ) else (
        echo  Se conserva la base existente.
        goto :crear_acceso
    )
)

:: Crear BD
echo  Creando base de datos %DB_NAME%...
"%PG_BIN%\psql.exe" -h 127.0.0.1 -U %DB_USER% -c "CREATE DATABASE %DB_NAME% WITH ENCODING 'UTF8' TEMPLATE=template0;" 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo  [ERROR] No se pudo crear la base de datos.
    echo  Verifique que PostgreSQL este corriendo y la contrasena sea correcta.
    pause
    exit /b 1
)

:: Restaurar backup
echo  Restaurando datos...
if exist "%INSTALL_DIR%db_backup\laboratorio_cli.sql" (
    "%PG_BIN%\psql.exe" -h 127.0.0.1 -U %DB_USER% -d %DB_NAME% -f "%INSTALL_DIR%db_backup\laboratorio_cli.sql" >nul 2>&1
    echo  Datos restaurados correctamente.
) else (
    echo  [AVISO] No se encontro backup. La BD queda vacia.
    echo  Ejecute el inicializador manualmente.
)

:crear_acceso
echo.
echo  Creando acceso directo en el escritorio...

:: Crear archivo .env junto al exe
echo FLASK_APP=run.py> "%INSTALL_DIR%LabClinico\.env"
echo FLASK_ENV=production>> "%INSTALL_DIR%LabClinico\.env"
echo SECRET_KEY=labclinico_prod_2026>> "%INSTALL_DIR%LabClinico\.env"
echo DATABASE_URL=postgresql+psycopg2://%DB_USER%:%DB_PASS%@127.0.0.1:5432/%DB_NAME%>> "%INSTALL_DIR%LabClinico\.env"

:: Crear script de inicio
echo @echo off> "%INSTALL_DIR%LabClinico\iniciar.bat"
echo title Laboratorio Clinico>> "%INSTALL_DIR%LabClinico\iniciar.bat"
echo cd /d "%%~dp0">> "%INSTALL_DIR%LabClinico\iniciar.bat"
echo start /min cmd /c "timeout /t 3 /nobreak >nul && start http://127.0.0.1:5000">> "%INSTALL_DIR%LabClinico\iniciar.bat"
echo LabClinico.exe>> "%INSTALL_DIR%LabClinico\iniciar.bat"
echo pause>> "%INSTALL_DIR%LabClinico\iniciar.bat"

:: Crear acceso directo en escritorio
set DESKTOP=%USERPROFILE%\Desktop
set SHORTCUT_VBS=%TEMP%\crear_acceso.vbs
echo Set oWS = WScript.CreateObject("WScript.Shell") > "%SHORTCUT_VBS%"
echo sLinkFile = "%DESKTOP%\Laboratorio Clinico.lnk" >> "%SHORTCUT_VBS%"
echo Set oLink = oWS.CreateShortcut(sLinkFile) >> "%SHORTCUT_VBS%"
echo oLink.TargetPath = "%INSTALL_DIR%LabClinico\iniciar.bat" >> "%SHORTCUT_VBS%"
echo oLink.WorkingDirectory = "%INSTALL_DIR%LabClinico" >> "%SHORTCUT_VBS%"
echo oLink.Description = "Laboratorio Clinico - Sistema de Gestion" >> "%SHORTCUT_VBS%"
echo oLink.Save >> "%SHORTCUT_VBS%"
cscript //nologo "%SHORTCUT_VBS%"
del "%SHORTCUT_VBS%"

echo.
echo  ============================================
echo   INSTALACION COMPLETADA
echo  ============================================
echo.
echo   Acceso directo creado en el escritorio.
echo   Para iniciar: doble click en "Laboratorio Clinico"
echo.
echo   URL: http://127.0.0.1:5000
echo   Usuario: admin
echo   Contrasena: Admin2026*
echo.
echo  ============================================
echo.
pause
