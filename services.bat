```bat id="m8q2xs"
@echo off


:: Solicitar permisos de administrador
net session >nul 2>&1
if %errorLevel% neq 0 (
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit
)

title Administrador de Bases de Datos

:menu
cls
echo =========================================
echo      ADMINISTRADOR DE DATABASES
echo =========================================
echo.
echo 1. Prender servicios
echo 2. Apagar servicios
echo 3. Salir
echo.

set /p opcion=Seleccione una opcion: 

if "%opcion%"=="1" goto menu_prender
if "%opcion%"=="2" goto menu_apagar
if "%opcion%"=="3" exit

goto menu


:: =========================================
:: MENU PRENDER
:: =========================================

:menu_prender
cls
echo =========================================
echo           PRENDER SERVICIOS
echo =========================================
echo.
echo 1. Prender TODO
echo 2. Prender especificos
echo 3. Volver
echo.

set /p prenderop=Seleccione una opcion: 

if "%prenderop%"=="1" goto start_all
if "%prenderop%"=="2" goto start_select
if "%prenderop%"=="3" goto menu

goto menu_prender


:: =========================================
:: MENU APAGAR
:: =========================================

:menu_apagar
cls
echo =========================================
echo           APAGAR SERVICIOS
echo =========================================
echo.
echo 1. Apagar TODO
echo 2. Apagar especificos
echo 3. Volver
echo.

set /p apagarop=Seleccione una opcion: 

if "%apagarop%"=="1" goto stop_all
if "%apagarop%"=="2" goto stop_select
if "%apagarop%"=="3" goto menu

goto menu_apagar


:: =========================================
:: PRENDER TODO
:: =========================================

:start_all
cls
echo Iniciando TODOS los servicios...

:: Oracle
net start OracleServiceXE
net start OracleOraDB21Home1TNSListener
net start OracleOraDB21Home1MTSRecoveryService
net start OracleVssWriterXE

:: MySQL
net start MySQL80

:: PostgreSQL
net start postgresql-x64-16

:: MSSQL
net start SQLWriter
net start MSSQLSERVER
net start SQLSERVERAGENT
net start SQLTELEMETRY

echo.
echo Todos los servicios fueron iniciados.
pause
goto menu


:: =========================================
:: PRENDER ESPECIFICOS
:: =========================================

:start_select
cls
echo =========================================
echo Seleccione los servicios a iniciar
echo (puede elegir varios separados por espacio)
echo.
echo 1 = Oracle XE
echo 2 = MySQL / Workbench
echo 3 = PostgreSQL
echo 4 = Microsoft SQL Server
echo =========================================
echo.

set /p servicios=Ingrese opciones: 

for %%a in (%servicios%) do (

    if %%a==1 (
        echo Iniciando Oracle XE...
        net start OracleServiceXE
        net start OracleOraDB21Home1TNSListener
        net start OracleOraDB21Home1MTSRecoveryService
        net start OracleVssWriterXE
    )

    if %%a==2 (
        echo Iniciando MySQL...
        net start MySQL80
    )

    if %%a==3 (
        echo Iniciando PostgreSQL...
        net start postgresql-x64-16
    )

    if %%a==4 (
        echo Iniciando Microsoft SQL Server...
        net start MSSQLSERVER
        net start SQLSERVERAGENT
        net start SQLWriter
        net start SQLTELEMETRY
    )
)

echo.
echo Servicios seleccionados iniciados.
pause
goto menu


:: =========================================
:: APAGAR TODO
:: =========================================

:stop_all
cls
echo Deteniendo TODOS los servicios...

:: Oracle
net stop OracleOraDB21Home1TNSListener
net stop OracleOraDB21Home1MTSRecoveryService
net stop OracleServiceXE
net stop OracleVssWriterXE

:: MySQL
net stop MySQL80

:: PostgreSQL
net stop postgresql-x64-16

:: MSSQL
net stop SQLSERVERAGENT
net stop SQLTELEMETRY
net stop SQLWriter
net stop MSSQLSERVER

echo.
echo Todos los servicios fueron detenidos.
pause
goto menu


:: =========================================
:: APAGAR ESPECIFICOS
:: =========================================

:stop_select
cls
echo =========================================
echo Seleccione los servicios a apagar
echo (puede elegir varios separados por espacio)
echo.
echo 1 = Oracle XE
echo 2 = MySQL / Workbench
echo 3 = PostgreSQL
echo 4 = Microsoft SQL Server
echo =========================================
echo.

set /p servicios=Ingrese opciones: 

for %%a in (%servicios%) do (

    if %%a==1 (
        echo Deteniendo Oracle XE...
        net stop OracleOraDB21Home1TNSListener
        net stop OracleOraDB21Home1MTSRecoveryService
        net stop OracleServiceXE
        net stop OracleVssWriterXE
    )

    if %%a==2 (
        echo Deteniendo MySQL...
        net stop MySQL80
    )

    if %%a==3 (
        echo Deteniendo PostgreSQL...
        net stop postgresql-x64-16
    )

    if %%a==4 (
        echo Deteniendo Microsoft SQL Server...
        net stop SQLSERVERAGENT
        net stop SQLTELEMETRY
        net stop SQLWriter
        net stop MSSQLSERVER
    )
)

echo.
echo Servicios seleccionados detenidos.
pause
goto menu
```
