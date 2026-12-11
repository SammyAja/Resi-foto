@echo off
setlocal
cd /d "%~dp0"
title Thermal Photo Studio - Server AI Lokal
if not exist ".venv\Scripts\python.exe" (
  echo Environment belum ada, menjalankan setup dulu...
  call setup.bat
)
call ".venv\Scripts\activate.bat"
echo [1/3] Memeriksa Python dan CUDA...
python tools\check_env.py
if errorlevel 1 (echo [GAGAL] Lingkungan bermasalah. Jalankan setup.bat. & pause & exit /b 1)
echo.
echo [2/3] Memeriksa model (tidak diunduh ulang jika sudah ada)...
python tools\download_models.py birefnet-lite
echo.
echo [3/3] Menjalankan server (model dimuat saat pertama dipakai)...
python -m server.main
echo.
echo Server berhenti. Jika ini karena error, salin pesan di atas.
pause
