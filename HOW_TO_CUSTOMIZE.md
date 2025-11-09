# 🎨 คู่มือการเปลี่ยน Icon, Logo และ App Name

## 📍 ตำแหน่งไฟล์สำคัญ

### 1️⃣ **App Name (ชื่อแอป)**

#### ไฟล์: `version.inc`

```cmake
# บรรทัดที่ 4
set(SLIC3R_APP_NAME "ElegooSlicer For Demo")  ← เปลี่ยนตรงนี้

# บรรทัดที่ 5 (ใช้เป็น Key ภายใน)
set(SLIC3R_APP_KEY "ElegooSlicer")  ← เปลี่ยนได้ แต่ระวังการ config

# บรรทัดที่ 18 (Version)
set(ELEGOOSLICER_SHORT_VERSION "1.1.8")  ← เปลี่ยน version ตรงนี้
```

**ตัวอย่าง:**
```cmake
set(SLIC3R_APP_NAME "MySlicer Pro")
set(SLIC3R_APP_KEY "MySlicer")
set(ELEGOOSLICER_SHORT_VERSION "1.0.0")
```

---

### 2️⃣ **Application Icons (ไอคอนของแอป)**

#### สำหรับ Windows:

**ไฟล์หลัก:**
```
resources/images/ElegooSlicer.ico          ← ไอคอน 256x256 (หลัก)
resources/images/ElegooSlicer-2.ico        ← ไอคอนแบบที่ 2
resources/images/ElegooSlicerTitle.ico     ← ไอคอน Title bar
```

**ไฟล์รูป PNG:**
```
resources/images/ElegooSlicer_32px.png     ← 32x32
resources/images/ElegooSlicer_64px.png     ← 64x64
resources/images/ElegooSlicer_128px.png    ← 128x128
resources/images/ElegooSlicer_192px.png    ← 192x192
```

#### สำหรับ macOS:

```
resources/images/ELEGOOSlicer.icns         ← macOS icon bundle
resources/images/ElegooSlicer-mac_256px.ico
resources/images/ElegooSlicer-mac_128px.png
resources/Icon.icns                        ← สำหรับ app bundle
```

#### สำหรับ Linux:

```
resources/images/ElegooSlicer.png          ← Linux icon
resources/images/ElegooSlicer.svg          ← Vector icon (แนะนำ)
```

---

### 3️⃣ **Application Logo (โลโก้)**

```
resources/images/elegoo-logo.png           ← โลโก้ Elegoo
resources/images/ElegooSlicer_about.svg    ← โลโก้หน้า About
resources/images/ElegooSlicer_gradient.svg ← โลโก้แบบ gradient
resources/images/ElegooSlicer_154_title.png ← โลโก้ Title (154px)
```

**โลโก้ Splash Screen:**
```
resources/images/ElegooSlicerTitle.png     ← Splash screen logo
resources/images/ElegooSlicerTitle.ico     ← Splash screen icon
```

---

## 🔧 วิธีการเปลี่ยนแปลง

### ขั้นตอนที่ 1: เตรียมไฟล์ใหม่

#### สำหรับ Windows Icon (.ico):

1. สร้างรูปไอคอน PNG ขนาด 256x256 หรือ 512x512
2. แปลงเป็น .ico ด้วยเครื่องมือ:
   - **Online:** https://convertico.com/
   - **Software:** GIMP, Photoshop, Icon Workshop
   - **Command line:** ImageMagick

   ```bash
   # ใช้ ImageMagick
   magick convert myicon.png -define icon:auto-resize=256,128,64,48,32,16 myicon.ico
   ```

3. แนะนำให้มีหลายขนาด: 16, 32, 48, 64, 128, 256

#### สำหรับ macOS Icon (.icns):

```bash
# สร้าง .icns จาก PNG 1024x1024
mkdir MyIcon.iconset
sips -z 16 16     icon.png --out MyIcon.iconset/icon_16x16.png
sips -z 32 32     icon.png --out MyIcon.iconset/icon_16x16@2x.png
sips -z 32 32     icon.png --out MyIcon.iconset/icon_32x32.png
sips -z 64 64     icon.png --out MyIcon.iconset/icon_32x32@2x.png
sips -z 128 128   icon.png --out MyIcon.iconset/icon_128x128.png
sips -z 256 256   icon.png --out MyIcon.iconset/icon_128x128@2x.png
sips -z 256 256   icon.png --out MyIcon.iconset/icon_256x256.png
sips -z 512 512   icon.png --out MyIcon.iconset/icon_256x256@2x.png
sips -z 512 512   icon.png --out MyIcon.iconset/icon_512x512.png
sips -z 1024 1024 icon.png --out MyIcon.iconset/icon_512x512@2x.png
iconutil -c icns MyIcon.iconset
```

#### สำหรับ PNG Logo:

```bash
# ขนาดที่แนะนำ
32x32    - ไอคอนเล็ก
64x64    - ไอคอนปกติ
128x128  - ไอคอนใหญ่
192x192  - ไอคอน HD
256x256+ - ไอคอนคุณภาพสูง
```

---

### ขั้นตอนที่ 2: แทนที่ไฟล์

```cmd
cd C:\Users\User\Best\ElegooSlicer

# Backup ไฟล์เดิม
mkdir backup_icons
copy resources\images\ElegooSlicer.ico backup_icons\
copy resources\images\elegoo-logo.png backup_icons\

# แทนที่ด้วยไฟล์ใหม่
copy your_new_icon.ico resources\images\ElegooSlicer.ico
copy your_new_logo.png resources\images\elegoo-logo.png
```

**สำคัญ:** ถ้าเปลี่ยนชื่อไฟล์ ต้องแก้ไข CMakeLists.txt ด้วย

---

### ขั้นตอนที่ 3: แก้ไข App Name

```cmd
# แก้ไข version.inc
notepad version.inc
```

เปลี่ยนบรรทัดที่ 4:
```cmake
# เดิม
set(SLIC3R_APP_NAME "ElegooSlicer For Demo")

# ใหม่
set(SLIC3R_APP_NAME "Your App Name Here")
```

---

### ขั้นตอนที่ 4: Rebuild

```cmd
# Clean build folder
rmdir /s /q build

# Build ใหม่
clean_and_build.bat

# หรือ
build_release_vs2022.bat
```

---

## 🎯 ไฟล์ที่ควรเปลี่ยน (Checklist)

### ✅ ไฟล์บังคับ (Minimum):

- [ ] `version.inc` → App Name
- [ ] `resources/images/ElegooSlicer.ico` → Windows Icon
- [ ] `resources/images/elegoo-logo.png` → Main Logo
- [ ] `resources/images/ElegooSlicerTitle.png` → Splash Screen

### ⭐ ไฟล์แนะนำ (Recommended):

- [ ] `resources/images/ElegooSlicer_32px.png`
- [ ] `resources/images/ElegooSlicer_64px.png`
- [ ] `resources/images/ElegooSlicer_128px.png`
- [ ] `resources/images/ElegooSlicer_192px.png`
- [ ] `resources/images/ElegooSlicer_about.svg` → About dialog
- [ ] `resources/images/ELEGOOSlicer.icns` → macOS (ถ้า build บน Mac)

### 📦 ไฟล์เพิ่มเติม (Optional):

- [ ] `resources/images/ElegooSlicer.svg` → Vector logo
- [ ] `resources/images/ElegooSlicer_gradient.svg`
- [ ] `resources/images/ElegooSlicer-2.ico` → Alternative icon

---

## 🔨 Advanced: แก้ไขใน Code

### ตำแหน่งที่อ้างอิง Icon ใน Code:

1. **CMakeLists.txt** (Root)
```cmake
# Search for: ElegooSlicer.ico
# Line ~200-300
```

2. **src/slic3r/CMakeLists.txt**
```cmake
# Search for: SLIC3R_APP_NAME
# Search for: Icon resources
```

3. **package.nsi** (Windows Installer)
```nsis
# Search for: Icon
# Search for: Logo
# แก้ไขพาธไฟล์ icon ใน installer
```

---

## 📝 Tips และคำแนะนำ

### 1. ขนาดไอคอนที่แนะนำ:

| Platform | ขนาด | ชนิดไฟล์ |
|----------|------|----------|
| Windows  | 256x256 | .ico (multi-size) |
| macOS    | 512x512, 1024x1024 | .icns |
| Linux    | 256x256 | .png, .svg |
| Installer| 256x256 | .ico |

### 2. คุณภาพรูป:

- ใช้ **PNG-24** หรือ **PNG-32** (มี alpha channel)
- สำหรับ vector ใช้ **SVG**
- ไอคอนควรมีพื้นหลังโปร่งใส (transparent)

### 3. การตั้งชื่อ:

ถ้าต้องการเปลี่ยนชื่อไฟล์:
```cmake
# ใน CMakeLists.txt หาและแทนที่
ElegooSlicer.ico → YourApp.ico
elegoo-logo.png → your-logo.png
```

### 4. ทดสอบ:

```cmd
# หลัง build เช็คไฟล์ใน
dir build\ElegooSlicer\resources\images\

# ทดสอบรันโปรแกรม
build\ElegooSlicer\elegoo-slicer.exe
```

---

## 🚀 ตัวอย่างการเปลี่ยนแปลงครบชุด

```cmd
# 1. Backup
cd C:\Users\User\Best\ElegooSlicer
mkdir my_backup
xcopy resources\images\*.ico my_backup\ /Y
xcopy resources\images\*logo*.png my_backup\ /Y
copy version.inc my_backup\

# 2. แทนที่ไฟล์
copy MyNewIcon.ico resources\images\ElegooSlicer.ico
copy MyNewLogo.png resources\images\elegoo-logo.png
copy MyNewLogo.png resources\images\ElegooSlicerTitle.png

# 3. แก้ไข App Name
notepad version.inc
# เปลี่ยน: set(SLIC3R_APP_NAME "My3D Slicer")

# 4. Clean & Rebuild
rmdir /s /q build
clean_and_build.bat

# 5. ทดสอบ
build\ElegooSlicer\elegoo-slicer.exe

# 6. สร้าง Installer
cd build
cpack -G NSIS
```

---

## ⚠️ ข้อควรระวัง

1. **ชื่อไฟล์:** ถ้าเปลี่ยนชื่อไฟล์ต้องแก้ใน CMakeLists.txt ด้วย
2. **ขนาดไฟล์:** icon ไม่ควรใหญ่เกิน 1MB
3. **Format:** Windows ต้องใช้ .ico, macOS ใช้ .icns
4. **Rebuild:** ต้อง clean build ทุกครั้งที่เปลี่ยน icon
5. **Cache:** ลบ build folder เพื่อให้แน่ใจว่าใช้ไฟล์ใหม่

---

## 🔗 เครื่องมือที่แนะนำ

### Icon Converters:
- **Online:** https://convertico.com/, https://cloudconvert.com/
- **Windows:** IcoFX, Icon Workshop
- **macOS:** Image2Icon, Icon Slate
- **Cross-platform:** GIMP (ฟรี)

### Icon Editors:
- **Figma** (ฟรี, web-based)
- **Inkscape** (ฟรี, SVG)
- **Adobe Illustrator** (เสียเงิน)
- **Affinity Designer** (เสียเงินครั้งเดียว)

### Image Optimization:
- **TinyPNG** - https://tinypng.com/
- **ImageOptim** (macOS)
- **PNGGauntlet** (Windows)

---

## 📞 ช่วยเหลือเพิ่มเติม

ถ้ามีปัญหา:
1. ตรวจสอบว่าไฟล์อยู่ใน `resources/images/`
2. เช็ค build log หา error เกี่ยวกับ icon
3. ลอง clean build ใหม่ทั้งหมด
4. ตรวจสอบว่า format ของไฟล์ถูกต้อง (.ico, .png)

---

**สร้างเมื่อ:** 2025-11-10
**Version:** 1.0
**สำหรับ:** ElegooSlicer 1.1.8+
