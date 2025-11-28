@echo off
echo ========================================
echo WAMP MySQL Authentication Fix
echo ========================================
echo.

echo Your MySQL service: wampmysqld
echo.

echo Step 1: Stopping WAMP MySQL...
net stop wampmysqld
if errorlevel 1 (
    echo Failed to stop MySQL. Try running as Administrator.
    pause
    exit /b 1
)

echo.
echo Step 2: Starting WAMP MySQL...
net start wampmysqld

echo.
echo Step 3: Connecting to MySQL to fix authentication...
echo.
echo Please run these commands in MySQL:
echo.
echo mysql -u root -p
echo.
echo Then paste these commands:
echo FLUSH PRIVILEGES;
echo ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY '';
echo FLUSH PRIVILEGES;
echo EXIT;
echo.
pause
