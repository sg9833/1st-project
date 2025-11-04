@echo off
REM Finance Tracker - Quick Start Script for Windows
REM This script helps you quickly start the Finance Tracker application

echo ==========================================
echo Finance Tracker - Quick Start
echo ==========================================
echo.

REM Check if Java is installed
echo Checking prerequisites...
java -version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Java is not installed!
    echo Please install Java 17 or higher from: https://adoptium.net/
    pause
    exit /b 1
) else (
    echo [OK] Java is installed
)

REM Check if MySQL is running
echo Checking MySQL...
tasklist /FI "IMAGENAME eq mysqld.exe" 2>NUL | find /I /N "mysqld.exe">NUL
if errorlevel 1 (
    echo [WARNING] MySQL is not running.
    echo Please start MySQL from Services or MySQL Workbench
    echo.
    echo Press any key to continue if MySQL is running...
    pause
) else (
    echo [OK] MySQL is running
)

echo.
echo Building application...
echo This may take a few minutes on first run...
echo.

REM Build the application
if exist mvnw.cmd (
    call mvnw.cmd clean package -DskipTests
) else (
    call mvn clean package -DskipTests
)

if errorlevel 1 (
    echo.
    echo [ERROR] Build failed!
    echo Please check the error messages above.
    pause
    exit /b 1
)

echo.
echo [OK] Build successful!
echo.
echo Starting Finance Tracker application...
echo.
echo ==========================================
echo Application will be available at:
echo http://localhost:8080
echo ==========================================
echo.
echo Press Ctrl+C to stop the application
echo.

REM Run the application
if exist mvnw.cmd (
    call mvnw.cmd spring-boot:run
) else (
    call mvn spring-boot:run
)
