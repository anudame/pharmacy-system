@echo off
echo ========================================
echo MySQL Authentication Fix
echo ========================================
echo.

echo Step 1: Stopping MySQL service...
net stop MySQL80
if errorlevel 1 (
    echo Failed to stop MySQL. Try running as Administrator.
    pause
    exit /b 1
)

echo.
echo Step 2: Creating custom config...
echo [mysqld] > "%PROGRAMDATA%\MySQL\MySQL Server 8.0\my.ini"
echo default_authentication_plugin=mysql_native_password >> "%PROGRAMDATA%\MySQL\MySQL Server 8.0\my.ini"

echo.
echo Step 3: Starting MySQL service...
net start MySQL80
if errorlevel 1 (
    echo Failed to start MySQL.
    pause
    exit /b 1
)

echo.
echo ========================================
echo MySQL Fixed Successfully!
echo ========================================
echo.
echo Now you can connect without authentication issues.
echo.
pause
