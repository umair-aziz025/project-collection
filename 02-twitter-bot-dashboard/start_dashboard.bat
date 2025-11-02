@echo off
title X Twitter Automation Dashboard
echo.
echo ===============================================
echo   X (Twitter) Automation Dashboard
echo ===============================================
echo.
echo Starting Flask web application...
echo Open your browser and go to: http://localhost:5000
echo.
echo Press Ctrl+C to stop the application
echo.

cd /d "%~dp0"
python twitter_bot_app.py
pause
