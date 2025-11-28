@echo off
echo ========================================
echo Creating Deployment Package
echo ========================================
echo.

set PACKAGE_NAME=pharmacy-deployment-%date:~-4,4%%date:~-10,2%%date:~-7,2%.zip

echo Creating deployment folder...
if exist deployment-package rmdir /s /q deployment-package
mkdir deployment-package

echo Copying required files...
xcopy /E /I /Y src deployment-package\src
xcopy /E /I /Y client\dist deployment-package\client\dist
xcopy /E /I /Y database deployment-package\database
xcopy /E /I /Y scripts deployment-package\scripts
xcopy /E /I /Y uploads deployment-package\uploads 2>nul
copy package.json deployment-package\
copy package-lock.json deployment-package\
copy .env deployment-package\
copy setup.sql deployment-package\
copy BUILD_INSTRUCTIONS.md deployment-package\
copy HOSTING_GUIDE.md deployment-package\

echo.
echo Creating ZIP file...
powershell Compress-Archive -Path deployment-package\* -DestinationPath %PACKAGE_NAME% -Force

echo.
echo Cleaning up...
rmdir /s /q deployment-package

echo.
echo ========================================
echo ✅ Deployment package created!
echo ========================================
echo.
echo File: %PACKAGE_NAME%
echo Size: 
dir %PACKAGE_NAME% | find "%PACKAGE_NAME%"
echo.
echo Upload this ZIP file to your hosting server.
echo See HOSTING_GUIDE.md for instructions.
echo.
pause
