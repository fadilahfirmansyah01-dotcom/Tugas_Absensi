@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================================
echo   Daftar Hadir Dosen Dpk - Universitas Nurul Jadid
echo ========================================================
echo.

where python >nul 2>nul
if %errorlevel%==0 (
  python --version >nul 2>nul
  if %errorlevel%==0 (
    echo [INFO] Menjalankan server lokal di http://localhost:8080 ...
    echo [INFO] Tekan Ctrl+C untuk menghentikan server.
    start "" "http://localhost:8080"
    python -m http.server 8080
    goto :eof
  )
)

where node >nul 2>nul
if %errorlevel%==0 (
  echo [INFO] Menjalankan aplikasi dengan npx serve ...
  start "" "http://localhost:3000"
  npx serve -l 3000 .
  goto :eof
)

echo [INFO] Membuka index.html langsung di browser default...
start "" "%~dp0index.html"
