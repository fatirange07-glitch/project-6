@echo off
setlocal enabledelayedexpansion

:: ========== SET PATH DESKTOP ==========
set "DESKTOP=%USERPROFILE%\Desktop"

:: ========== FOLDER SUMBER (SimulasiDrive_D) ==========
set "SRC=%DESKTOP%\SimulasiDrive_D"
mkdir "%SRC%"

echo Membuat struktur SimulasiDrive_D ...
echo.

:: ========== LOOP 10 FOLDER UTAMA ==========
for /L %%i in (1,1,10) do (
    set "MainFolder=Folder_%%i"
    mkdir "%SRC%\!MainFolder!"

    echo Membuat !MainFolder! ...

    :: ===== SubFolder A =====
    mkdir "%SRC%\!MainFolder!\SubFolder_A"

    echo file kosong>"%SRC%\!MainFolder!\SubFolder_A\dokumen_%%i_A.pdf"
    echo data,contoh>"%SRC%\!MainFolder!\SubFolder_A\data_%%i_A.csv"
    echo catatan contoh>"%SRC%\!MainFolder!\SubFolder_A\catatan_%%i_A.txt"
    echo laporan contoh>"%SRC%\!MainFolder!\SubFolder_A\laporan_%%i_A.docx"
    echo @echo off>"%SRC%\!MainFolder!\SubFolder_A\aplikasi_%%i_A.bat"

    :: ===== SubFolder B =====
    mkdir "%SRC%\!MainFolder!\SubFolder_B"
    echo contoh>"%SRC%\!MainFolder!\SubFolder_B\file_%%i_1.txt"
    echo {}>"%SRC%\!MainFolder!\SubFolder_B\script_%%i.py"
    echo DBFILE>"%SRC%\!MainFolder!\SubFolder_B\database_%%i.db"
    echo konfigurasi>"%SRC%\!MainFolder!\SubFolder_B\config_%%i.ini"
    echo data>"%SRC%\!MainFolder!\SubFolder_B\data_%%i.csv"

    :: ===== SubFolder C =====
    mkdir "%SRC%\!MainFolder!\SubFolder_C"
    echo doc>"%SRC%\!MainFolder!\SubFolder_C\doc_%%i.pdf"
    echo report>"%SRC%\!MainFolder!\SubFolder_C\report_%%i.docx"
    echo note>"%SRC%\!MainFolder!\SubFolder_C\note_%%i.txt"
    echo @echo run>"%SRC%\!MainFolder!\SubFolder_C\run_%%i.bat"
    echo {}>"%SRC%\!MainFolder!\SubFolder_C\script_%%i.py"
    echo DB>"%SRC%\!MainFolder!\SubFolder_C\database_%%i.db"
)

echo.
echo Struktur SimulasiDrive_D selesai dibuat!
echo.

:: ========== FOLDER DESTINASI BACKUP ==========
set "DEST=%DESKTOP%\SimulasiDrive_C"
mkdir "%DEST%"

:: Folder backup format: DataRecovery_YYYYMMDD_HHMM
for /f "tokens=1-4 delims=/ " %%a in ("%date%") do (
    for /f "tokens=1-2 delims=: " %%x in ("%time%") do (
        set "REC=%DEST%\DataRecovery_%%d%%b%%c_%%x%%y"
    )
)

mkdir "%REC%"

echo Folder backup dibuat: "%REC%"
echo.
echo ==== SEMUA PROSES SELESAI ====
echo Tekan tombol apa saja untuk keluar...
pause