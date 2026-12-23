@echo off
setlocal

REM Find the project directory
cd /d "%~dp0"

REM Find USB drive
set "USB_ROOT=%~d0\"

REM Find ModelSim
set "MODELSIM=%USB_ROOT%Software\Model_Sim\modelsim_ase\win32aloem\modelsim.exe"

REM Verify ModelSim exists
if not exist "%MODELSIM%" (
    echo ERROR: Cannot find ModelSim!
    pause
    exit /b 1
)

REM Create work library if needed
if not exist "work" mkdir work

REM Launch ModelSim in the project directory
"%MODELSIM%" -do "vlib work; vmap work work"

pause

