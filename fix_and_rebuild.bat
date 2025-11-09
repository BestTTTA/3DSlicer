@echo off
REM ============================================
REM Script to fix and rebuild ElegooSlicer
REM ============================================

echo ============================================
echo ElegooSlicer Fix and Rebuild Script
echo ============================================
echo.

REM Check if we're in the correct directory
if not exist "version.inc" (
    echo ERROR: Please run this script from the ElegooSlicer root directory
    pause
    exit /b 1
)

echo [Step 1/5] Checking build environment...
echo.

REM Check for Visual Studio 2019
where msbuild >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: MSBuild not found. Please run this in "x64 Native Tools Command Prompt for VS 2019"
    echo.
    echo How to fix:
    echo 1. Open "x64 Native Tools Command Prompt for VS 2019" from Start Menu
    echo 2. Navigate to: %CD%
    echo 3. Run this script again
    pause
    exit /b 1
)

echo ✓ MSBuild found
echo.

REM Check for CMake
where cmake >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: CMake not found. Please install CMake 3.14 or later
    pause
    exit /b 1
)
echo ✓ CMake found
echo.

echo [Step 2/5] Checking dependencies...
echo.

if not exist "deps\build\ElegooSlicer_dep\usr\local" (
    echo Dependencies not found. Building dependencies first...
    echo This may take a while - 30 to 60 minutes...
    echo.
    call build_release_vs2022.bat deps
    if %ERRORLEVEL% NEQ 0 (
        echo ERROR: Failed to build dependencies
        pause
        exit /b 1
    )
    echo ✓ Dependencies built successfully
) else (
    echo ✓ Dependencies already built
)
echo.

echo [Step 3/5] Cleaning previous slicer build...
echo.

if exist "build\src" (
    echo Removing old build files...
    rmdir /s /q build\src 2>nul
    rmdir /s /q build\ElegooSlicer 2>nul
    del /q build\CMakeCache.txt 2>nul
    del /q build\*.cmake 2>nul
    echo ✓ Cleaned old build files
) else (
    echo ✓ No previous build to clean
)
echo.

echo [Step 4/5] Building ElegooSlicer...
echo.
echo This will take 20 to 40 minutes depending on your system.
echo Please be patient and do not close this window.
echo.

REM Build slicer only
call build_release_vs2022.bat slicer

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ========================================
    echo ERROR: Build failed!
    echo ========================================
    echo.
    echo Please check the error messages above.
    echo Common issues:
    echo   1. Not running in "x64 Native Tools Command Prompt for VS 2019"
    echo   2. Missing dependencies (Git LFS files not downloaded)
    echo   3. Insufficient disk space
    echo   4. Antivirus blocking compilation
    echo.
    pause
    exit /b 1
)

echo.
echo [Step 5/5] Verifying build...
echo.

if not exist "build\src\Release\elegoo-slicer.exe" (
    echo ERROR: elegoo-slicer.exe not found!
    echo Build may have failed. Please check the output above.
    pause
    exit /b 1
)

if not exist "build\src\Release\ElegooSlicer.dll" (
    echo ERROR: ElegooSlicer.dll not found!
    echo Build may have failed. Please check the output above.
    pause
    exit /b 1
)

echo ✓ elegoo-slicer.exe found
echo ✓ ElegooSlicer.dll found
echo.

echo ============================================
echo ✓ BUILD SUCCESSFUL!
echo ============================================
echo.
echo Built files location:
echo   - Executable: build\src\Release\elegoo-slicer.exe
echo   - Installed: build\ElegooSlicer\
echo.
echo Next steps:
echo   1. To create installer: cd build ^&^& cpack -G NSIS
echo   2. To run the app: build\ElegooSlicer\elegoo-slicer.exe
echo.
pause
