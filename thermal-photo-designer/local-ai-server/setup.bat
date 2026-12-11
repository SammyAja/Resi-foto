@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"
title Thermal Photo Studio - Setup Server AI Lokal
echo ============================================================
echo  Setup Server AI Lokal (sekali saja, butuh internet)
echo ============================================================

set "PY="
for %%V in (3.12 3.11 3.13 3.10) do (
  if not defined PY (
    py -%%V --version >nul 2>nul && set "PY=py -%%V"
  )
)
if not defined PY (
  python --version >nul 2>nul && set "PY=python"
)
if not defined PY (
  echo [GAGAL] Python tidak ditemukan. Pasang Python 3.12 dari https://www.python.org/downloads/
  echo         dan centang "Add python.exe to PATH", lalu jalankan setup.bat lagi.
  pause & exit /b 1
)
echo Python: %PY%

if not exist ".venv\Scripts\python.exe" (
  echo Membuat environment .venv ...
  %PY% -m venv .venv || (echo [GAGAL] Tidak bisa membuat venv. & pause & exit /b 1)
)
call ".venv\Scripts\activate.bat"
python -m pip install --upgrade pip >nul
echo Memasang paket (onnxruntime-gpu + CUDA/cuDNN dari pip, +/- 2 GB pada pemasangan pertama) ...
pip uninstall -y onnxruntime >nul 2>nul
pip install -r requirements.txt || (echo [GAGAL] Pemasangan paket gagal. Periksa internet lalu coba lagi. & pause & exit /b 1)

if not exist ".env" (
  echo.
  set /p VURL="Alamat website Vercel Anda (contoh https://nama-app.vercel.app, kosongkan jika belum): "
  if defined VURL (echo AI_ALLOWED_ORIGINS=!VURL!> .env) else (type nul > .env)
)

echo.
python tools\check_env.py
echo.
python tools\download_models.py birefnet-lite || echo [!] Unduh model gagal. Server tetap bisa dijalankan, tetapi hapus background belum tersedia.
echo.
echo Selesai. Jalankan start-ai-server.bat untuk memulai server.
pause
