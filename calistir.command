#!/bin/bash
cd "$(dirname "$0")" || exit 1
export STREAMLIT_BROWSER_GATHER_USAGE_STATS=false

PY=$(command -v python3 || command -v python)
if [ -z "$PY" ]; then
    echo "Python bulunamadi. Python 3.11 veya ustunu https://www.python.org/downloads/ adresinden kurun."
    read -r -p "Kapatmak icin Enter'a basin"
    exit 1
fi
if ! "$PY" -c "import sys; sys.exit(0 if sys.version_info >= (3,11) else 1)"; then
    echo "Python 3.11 veya ustu gerekiyor. https://www.python.org/downloads/ adresinden guncelleyin."
    read -r -p "Kapatmak icin Enter'a basin"
    exit 1
fi

if [ ! -x ".venv/bin/python" ]; then
    echo "Ilk kurulum basliyor: proje icin ayri bir ortam hazirlaniyor..."
    "$PY" -m venv .venv || exit 1
fi

if ! cmp -s requirements.txt .venv/requirements.kurulu.txt; then
    echo "Gerekli kutuphaneler kuruluyor. Ilk seferde 3-5 dakika surer, yaklasik 500 MB yer kaplar, internet gerekir..."
    .venv/bin/python -m pip install --disable-pip-version-check -q -r requirements.txt || exit 1
    cp requirements.txt .venv/requirements.kurulu.txt
fi

if [ ! -f "openai_anahtar.txt" ]; then
    {
        echo "# OpenAI API anahtarinizi bu satirlarin ALTINA yapistirin, dosyayi kaydedip kapatin."
        echo "# Anahtar sk- ile baslar. Almak icin: https://platform.openai.com/api-keys"
        echo "# Bu dosyayi kimseyle paylasmayin."
    } > openai_anahtar.txt
    if command -v open >/dev/null 2>&1; then
        open -e openai_anahtar.txt
    elif command -v xdg-open >/dev/null 2>&1; then
        xdg-open openai_anahtar.txt >/dev/null 2>&1
    fi
    read -r -p "Anahtari yapistirip dosyayi kaydettikten sonra Enter'a basin"
fi

if [ -n "$ESLESTIRICI_SADECE_KUR" ]; then
    echo "Kurulum tamam."
    exit 0
fi

echo
echo "Site aciliyor. Bu pencereyi kapatirsaniz site de kapanir."
exec .venv/bin/python -m streamlit run app.py
