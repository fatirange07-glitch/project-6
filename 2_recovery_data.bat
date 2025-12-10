@echo off
setlocal enabledelayedexpansion

:: ============ PATH FOLDER ============
set "DESKTOP=%USERPROFILE%\Desktop"
set "SRC=%DESKTOP%\SimulasiDrive_D"
set "DEST=%DESKTOP%\SimulasiDrive_C"

:: ============ CEK FOLDER SUMBER ============
if not exist "%SRC%" (
    echo Folder sumber tidak ditemukan!
    echo Pastikan 1_setup_simulasi.bat sudah dijalankan.
    pause
    exit /b
)

:: ============ BUAT FOLDER BACKUP BARU ============
for /f "tokens=1-4 delims=/ " %%a in ("%date%") do (
    for /f "tokens=1-2 delims=: " %%x in ("%time%") do (
        set "REC=%DEST%\DataRecovery_%%d%%b%%c_%%x%%y"
    )
)

mkdir "%REC%"

echo ============================
echo   PROSES RECOVERY DIMULAI
echo ============================

:: ============ COPY FILE DENGAN QUOTES ============
xcopy "%SRC%" "%REC%" /E /H /C /I /Y

echo.
echo Recovery selesai!
echo Lokasi Backup:
echo "%REC%"
echo.

:: ============ BUAT LOG ============
(
echo ===== LOG RECOVERY DATA =====
echo Waktu Mulai : %date% %time%
echo Folder Sumber: "%SRC%"
echo Folder Tujuan: "%REC%"
) > "%REC%\recovery_log.txt"

echo Log sudah dibuat.
echo.
pause