● เมื่อเปลี่ยน Icon, Logo หรือ App Name แล้ว ให้ rebuild ตามขั้นตอนนี้ครับ:

  🔄 วิธี Rebuild หลังเปลี่ยน Icon/Logo/Name

  วิธีที่ 1: Clean Build ทั้งหมด (แนะนำ) ⭐

  cd C:\Users\User\Best\ElegooSlicer

  # ลบ build folder ทั้งหมด
  rmdir /s /q build

  # Build ใหม่ทั้งหมด
  clean_and_build.bat

  เวลาที่ใช้: 30-60 นาที (build ทั้งหมดรวม dependencies)

  ---
  วิธีที่ 2: Clean เฉพาะ Slicer (เร็วกว่า) ⚡

  cd C:\Users\User\Best\ElegooSlicer

  # ลบเฉพาะส่วน slicer (เก็บ dependencies ไว้)
  rmdir /s /q build\src
  rmdir /s /q build\ElegooSlicer
  del /q build\CMakeCache.txt

  # Build เฉพาะ slicer
  build_release_vs2022.bat slicer

  เวลาที่ใช้: 20-40 นาที (build เฉพาะ slicer)

  ---
  วิธีที่ 3: ใช้ Script อัตโนมัติ 🤖

  fix_and_rebuild_vs2022.bat

  Script นี้จะ:
  - ตรวจสอบ environment
  - Clean build files
  - Rebuild slicer
  - ตรวจสอบว่า build สำเร็จ

  ---
  วิธีที่ 4: Manual Step-by-Step 📝

  # 1. เปิด x64 Native Tools Command Prompt for VS 2022

  # 2. ไปยัง project folder
  cd C:\Users\User\Best\ElegooSlicer

  # 3. ลบ build folder
  rmdir /s /q build

  # 4. สร้าง build folder ใหม่
  mkdir build
  cd build

  # 5. Generate project files
  cmake .. -G "Visual Studio 17 2022" -A x64 -DBBL_RELEASE_TO_PUBLIC=1 -DCMAKE_PREFIX_PATH="%CD%\..\deps\build\ElegooSlicer_dep\usr\local"
  -DCMAKE_INSTALL_PREFIX="./ElegooSlicer" -DCMAKE_BUILD_TYPE=Release

  # 6. Build
  cmake --build . --config Release --target ALL_BUILD -- -m

  # 7. Run gettext (สำหรับ localization)
  cd ..
  call run_gettext.bat

  # 8. Install
  cd build
  cmake --build . --target install --config Release

  ---
  ⚡ เทียบความเร็ว:

  | วิธี      | เวลา       | เมื่อไหร่ควรใช้                           |
  |-----------|------------|-------------------------------------------|
  | วิธีที่ 1 | 30-60 นาที | เปลี่ยน App Name หรือแก้ไข CMakeLists.txt |
  | วิธีที่ 2 | 20-40 นาที | เปลี่ยนแค่ Icon/Logo (ไม่แก้ไข config)    |
  | วิธีที่ 3 | 20-60 นาที | ไม่แน่ใจ ใช้ script จัดการให้             |
  | วิธีที่ 4 | 30-60 นาที | เข้าใจ CMake และต้องการควบคุมเอง          |

  ---
  📋 Checklist หลัง Rebuild:

  # ตรวจสอบว่า build สำเร็จ
  dir build\src\Release\elegoo-slicer.exe
  dir build\src\Release\ElegooSlicer.dll

  # ตรวจสอบว่ามี resources
  dir build\ElegooSlicer\resources\images\

  # ทดสอบรันโปรแกรม
  build\ElegooSlicer\elegoo-slicer.exe

  ---
  🎯 ตัวอย่างครบวงจร:

  REM ===== ตัวอย่างการเปลี่ยนและ rebuild =====

  REM 1. เตรียม backup
  cd C:\Users\User\Best\ElegooSlicer
  mkdir backup_%date:~-4,4%%date:~-10,2%%date:~-7,2%
  copy resources\images\*.ico backup_%date:~-4,4%%date:~-10,2%%date:~-7,2%\
  copy version.inc backup_%date:~-4,4%%date:~-10,2%%date:~-7,2%\

  REM 2. แทนที่ไฟล์
  copy MyNewIcon.ico resources\images\ElegooSlicer.ico /Y
  copy MyNewLogo.png resources\images\elegoo-logo.png /Y
  copy MyNewSplash.png resources\images\ElegooSlicerTitle.png /Y

  REM 3. แก้ไข App Name
  REM แก้ด้วยมือใน version.inc หรือใช้ PowerShell:
  powershell -Command "(Get-Content version.inc) -replace 'ElegooSlicer For Demo', 'My3D Slicer' | Set-Content version.inc"

  REM 4. Clean & Rebuild
  rmdir /s /q build
  clean_and_build.bat

  REM 5. ตรวจสอบ
  build\ElegooSlicer\elegoo-slicer.exe

  REM 6. สร้าง Installer (ถ้าต้องการ)
  cd build
  cpack -G NSIS

  ---
  ⚠️ สิ่งที่ต้องระวัง:

  1. ต้อง Clean Build ในกรณี:

  - ✅ เปลี่ยน App Name
  - ✅ เปลี่ยนชื่อไฟล์ icon/logo
  - ✅ แก้ไข CMakeLists.txt
  - ✅ แก้ไข version.inc

  2. อาจไม่ต้อง Clean ในกรณี:

  - ❓ แทนที่ไฟล์ icon/logo โดยใช้ชื่อเดิม (แต่แนะนำให้ clean)

  3. ปัญหาที่พบบ่อย:

  ปัญหา: Icon ไม่เปลี่ยน
  # แก้: ลบ cache Windows Explorer
  ie4uinit.exe -show
  # หรือ restart Explorer
  taskkill /f /im explorer.exe
  start explorer.exe

  ปัญหา: App Name ไม่เปลี่ยน
  # แก้: Clean build ทั้งหมด
  rmdir /s /q build
  clean_and_build.bat

  ปัญหา: Build error หลังเปลี่ยน
  # แก้: ตรวจสอบ format ไฟล์
  # Icon ต้องเป็น .ico (Windows)
  # PNG ต้องเป็น RGB หรือ RGBA

  ---
  🚀 Quick Reference Card:

  # สำหรับคนรีบ:

  # เปลี่ยน Icon/Logo เฉยๆ
  rmdir /s /q build\src
  rmdir /s /q build\ElegooSlicer
  build_release_vs2022.bat slicer

  # เปลี่ยน App Name
  rmdir /s /q build
  clean_and_build.bat

  # เปลี่ยนทั้ง Icon และ Name
  rmdir /s /q build
  clean_and_build.bat

  # รีบมาก ใช้ script
  clean_and_build.bat

  ---
  📞 หลัง Build เสร็จ:

  ทดสอบ:

  # รันโปรแกรม
  build\ElegooSlicer\elegoo-slicer.exe

  # เช็ค version
  build\ElegooSlicer\elegoo-slicer.exe --version

  # เช็ค icon (ดูที่หน้าต่างโปรแกรม)
  # เช็ค App Name (ดูที่ Title bar และ About)

  สร้าง Installer:

  cd build
  cpack -G NSIS
  # ได้ไฟล์: ElegooSlicer_Windows_Installer_V*.exe

  สร้าง Portable:

  cd build
  "C:\Program Files\7-Zip\7z.exe" a -tzip My3DSlicer_Portable.zip ElegooSlicer

  ---
  สรุป: ใช้ clean_and_build.bat เป็นวิธีที่ง่ายและปลอดภัยที่สุด! 😊