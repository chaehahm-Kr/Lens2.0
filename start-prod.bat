@echo off
echo ===================================================
echo   Lens-Shoe-Report: Production Server Starter
echo ===================================================
echo.
echo This script is optimized for long-running environments.
echo It eliminates memory leaks caused by hot-reloading.
echo.

echo [1/3] Clearing zombie ports to prevent conflicts...
call npx kill-port 5173 5174 5175 3005

echo.
echo [2/3] Building the latest frontend codebase...
call npm run build:client

echo.
echo [3/3] Starting the Production Server on Port 5173...
echo ---------------------------------------------------
echo   Go to: http://localhost:5173/upc-moving
echo ---------------------------------------------------
call npm run prod

pause
