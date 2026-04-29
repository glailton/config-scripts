@echo off
setlocal enabledelayedexpansion

set EMULATOR_PATH=%ANDROID_HOME%\emulator\emulator.exe

:menu
cls
echo ===================================
echo        Emuladores Android
echo ===================================
echo CELULARES:
echo  1. Pixel_8_14             (API 34)
echo  2. Galaxy_A12_API_34      (API 34)
echo  3. CELL_Pixel_XL_13       (API 33)
echo.
echo TABLETS:
echo  4. Tablet_Pixel_C_API_34  (API 34)
echo  5. Tablet_800x1280        (API 33)
echo  6. TABLET_Nexus_7_API_30  (API 30)
echo ===================================
set /p choice="Digite o numero do emulador: "

if "%choice%"=="1" set AVD=Pixel_8_14
if "%choice%"=="2" set AVD=Galaxy_A12_API_34
if "%choice%"=="3" set AVD=CELL_Pixel_XL_13
if "%choice%"=="4" set AVD=Tablet_Pixel_C_API_34
if "%choice%"=="5" set AVD=Tablet_800x1280
if "%choice%"=="6" set AVD=TABLET_Nexus_7_API_30

if not defined AVD (
    echo Opção inválida.
    pause
    goto menu
)

echo.
echo Deseja iniciar com Cold Boot?
echo [Pressione ENTER para iniciar normalmente]
echo 1. Sim (Cold Boot)
echo 2. Nao (Inicio normal - PADRAO)
set /p coldboot="Escolha 1 ou 2 (padrao = 2): "

if "%coldboot%"=="1" (
    set "BOOT_OPTION=-no-snapshot"
) else (
    set "BOOT_OPTION="
)

echo Iniciando o emulador %AVD% %BOOT_OPTION%...
start "" "%EMULATOR_PATH%" -avd %AVD% %BOOT_OPTION%

echo Aguardando o emulador iniciar...
timeout /t 20 > nul

echo Coletando logs do emulador...
"%ADB_PATH%" wait-for-device
"%ADB_PATH%" logcat
