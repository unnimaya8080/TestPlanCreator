@echo off
title TestCraft - Starting...
echo.
echo  ============================================
echo   TestCraft - Manual Test Plan Generator
echo  ============================================
echo.

echo  [1/2] Installing dependencies...
pip install Django==4.2.8 requests==2.31.0 python-decouple==3.8 --quiet

echo  [2/2] Starting server...
echo.
echo  -----------------------------------------------
echo   Open your browser and go to:
echo   http://127.0.0.1:8000
echo  -----------------------------------------------
echo.
echo  Press Ctrl+C to stop the server.
echo.

python manage.py migrate --run-syncdb -v 0
python manage.py runserver 8000

pause
