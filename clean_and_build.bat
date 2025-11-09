@echo off
REM ============================================
REM Clean CMake cache and rebuild with VS 2022
REM ============================================

echo ============================================
echo Clean and Build for VS 2022
echo ============================================
echo.

if not exist "version.inc" (
    echo ERROR: Please run from ElegooSlicer root directory
    pause
    exit /b 1
)

echo Deleting entire build folder to remove VS 2019 cache...
echo.

if exist "build" (
    rmdir /s /q build
    echo ✓ Deleted build folder
) else (
    echo ✓ Build folder doesn't exist
)

echo.
echo Starting fresh build with Visual Studio 2022...
echo This will take 30-60 minutes.
echo.

call build_release_vs2022.bat

echo.
if exist "build\src\Release\elegoo-slicer.exe" (
    echo ============================================
    echo ✓ BUILD SUCCESSFUL!
    echo ============================================
    echo.
    echo Files are in: build\ElegooSlicer\
    echo.
) else (
    echo ============================================
    echo ✗ BUILD FAILED
    echo ============================================
    echo.
    echo Please check the error messages above.
    echo.
)

pause
