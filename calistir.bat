@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
title BUders Videosu Eslestirici
set STREAMLIT_BROWSER_GATHER_USAGE_STATS=false

set "PY="
where py >nul 2>nul && set "PY=py -3"
if not defined PY (
    where python >nul 2>nul && set "PY=python"
)
if defined PY (
    %PY% -c "import sys; sys.exit(0 if sys.version_info >= (3,11) else 1)" >nul 2>nul
    if not errorlevel 1 goto :python_tamam
)

echo.
echo Python 3.11 veya ustu bulunamadi.
where winget >nul 2>nul
if errorlevel 1 goto :python_elle
echo Python'u simdi otomatik kurabilirim (Microsoft winget ile, yonetici izni gerekmez, yaklasik 30 MB, internet gerekir).
choice /c EH /n /m "Kurulsun mu? [E] Evet  [H] Hayir : "
if errorlevel 2 goto :python_elle
echo Python kuruluyor, lutfen bekleyin...
winget install -e --id Python.Python.3.12 --scope user --accept-source-agreements --accept-package-agreements
set "KURULAN=%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
if not exist "%KURULAN%" goto :python_elle
set PY="%KURULAN%"
%PY% -c "import sys; sys.exit(0 if sys.version_info >= (3,11) else 1)" >nul 2>nul
if errorlevel 1 goto :python_elle

:python_tamam
if not exist ".venv\Scripts\python.exe" (
    echo Ilk kurulum basliyor: proje icin ayri bir ortam hazirlaniyor...
    %PY% -m venv .venv
    if errorlevel 1 goto :hata
)

fc /b requirements.txt ".venv\requirements.kurulu.txt" >nul 2>nul
if errorlevel 1 (
    echo Gerekli kutuphaneler kuruluyor. Ilk seferde 3-5 dakika surer, yaklasik 500 MB yer kaplar, internet gerekir...
    ".venv\Scripts\python.exe" -m pip install --disable-pip-version-check -q -r requirements.txt
    if errorlevel 1 goto :hata
    copy /y requirements.txt ".venv\requirements.kurulu.txt" >nul
)

if not exist "openai_anahtar.txt" (
    (
        echo # OpenAI API anahtarinizi bu satirlarin ALTINA yapistirin, dosyayi kaydedip kapatin.
        echo # Anahtar sk- ile baslar. Almak icin: https://platform.openai.com/api-keys
        echo # Bu dosyayi kimseyle paylasmayin.
    ) > "openai_anahtar.txt"
    echo Not Defteri aciliyor: anahtarinizi yapistirip kaydedin ve Not Defteri'ni kapatin.
    start /wait notepad "openai_anahtar.txt"
)

if defined ESLESTIRICI_SADECE_KUR (
    echo Kurulum tamam.
    exit /b 0
)

echo.
echo Site aciliyor. Bu pencereyi kapatirsaniz site de kapanir.
".venv\Scripts\python.exe" -m streamlit run app.py
if errorlevel 1 goto :hata
exit /b 0

:python_elle
echo.
echo Python 3.11 veya ustunu https://www.python.org/downloads/ adresinden kurun.
echo Kurulumda "Add python.exe to PATH" kutusunu isaretleyin, sonra bu dosyayi tekrar calistirin.
pause
exit /b 1

:hata
echo.
echo Bir hata olustu. Yukaridaki mesaji kontrol edin ve gerekirse README.md dosyasina bakin.
pause
exit /b 1
