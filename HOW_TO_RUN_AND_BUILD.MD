  1️⃣ ทดสอบรันโปรแกรม:

  cd C:\Users\User\Best\ElegooSlicer
  build\ElegooSlicer\elegoo-slicer.exe

  2️⃣ สร้าง Windows Installer:

  cd build
  cpack -G NSIS

  จะได้ไฟล์: ElegooSlicer_Windows_Installer_V*.exe

  3️⃣ สร้าง Portable ZIP:

  cd build
  "C:\Program Files\7-Zip\7z.exe" a -tzip ElegooSlicer_Portable.zip ElegooSlicer

  ---
  📁 ไฟล์ที่ได้:

  ตำแหน่งไฟล์สำคัญ:
  - โปรแกรมหลัก: build\ElegooSlicer\elegoo-slicer.exe
  - DLL: build\ElegooSlicer\ElegooSlicer.dll
  - Resources: build\ElegooSlicer\resources\
  - All files: build\ElegooSlicer\

  ---



  ถ้าต้องการ build ใหม่:

  # วิธีที่ 1: Build ทั้งหมด
  clean_and_build.bat

  # วิธีที่ 2: Build เฉพาะ slicer (ถ้า dependencies ยังอยู่)
  build_release_vs2022.bat slicer

  # วิธีที่ 3: Clean build ทั้งหมด
  rmdir /s /q build
  build_release_vs2022.bat

  ---
  🎯 สิ่งที่ได้เรียนรู้:

  1. ✅ ElegooSlicer ต้องใช้ Visual Studio (2019 หรือ 2022)
  2. ✅ ต้องเปิด "x64 Native Tools Command Prompt" เท่านั้น
  3. ✅ CMake cache ต้องตรงกับ VS version
  4. ✅ VS 2022 เข้มงวดกว่า ต้อง include headers ที่จำเป็นชัดเจน
  5. ✅ การ build ใช้เวลา 30-60 นาที