# نظام الأرشيف الإلكتروني للمستشفيات
# Hospital Electronic Archive System

نظام أرشيف إلكتروني حديث للمستشفيات يعمل على سطح المكتب بدون احتياج للإنترنت

A modern electronic archive system for hospitals that works offline on desktop computers.

## المميزات / Features

### عربي / Arabic
- تشغيل كامل على سطح المكتب بدون إنترنت
- قاعدة بيانات SQLite محلية
- تخزين ملفات PDF محلياً
- بحث ذكي وسريع جداً
- دعم كامل للغة العربية والإنجليزية (RTL/LTR)
- واجهة مستخدم حديثة وسهلة
- نظام إدارة مستخدمين متكامل
- استيراد وتصدير البيانات
- دعم السحابة الإلكترونية (Google Drive, OneDrive, Dropbox)

### English
- Complete offline desktop operation
- Local SQLite database
- Local PDF file storage
- Smart and fast search
- Full Arabic and English support (RTL/LTR)
- Modern and easy-to-use interface
- Complete user management system
- Data import and export
- Cloud storage support (Google Drive, OneDrive, Dropbox)

## متطلبات النظام / System Requirements

- Windows 10/11 (64-bit أو 32-bit)
- macOS 10.14 أو أحدث
- Linux (Ubuntu 18.04+ أو ما أشبه)
- 4 GB RAM (8 GB مفضل)
- 500 MB مساحة تخزين خالية

## تثبيت / Installation

### Windows
1. حمّل ملف `Hospital-Archive-System-Setup.exe`
2. شغّل المثبت واتبع تعليمات التثبيت
3. استخدم الاختصار على سطح المكتب لفتح البرنامج

### macOS
1. حمّل ملف `Hospital-Archive-System.dmg`
2. اسحب التطبيق إلى مجلد Applications
3. افتح البرنامج من Launchpad أو Applications

### Linux
```bash
# لـ .AppImage
chmod +x Hospital-Archive-System.AppImage
./Hospital-Archive-System.AppImage

# لـ .deb (Ubuntu/Debian)
sudo dpkg -i hospital-archive-system.deb
sudo apt-get install -f
```

## بيانات الدخول / Login Credentials

- **اسم المستخدم:** `admin`
- **كلمة المرور:** `admin`

## بناء من المصدر / Building from Source

### متطلبات التطوير / Prerequisites
- Node.js 18+
- npm أو yarn
- Python 3.x (لبناء better-sqlite3)
- C++ كومبايلر (للويندوز: Visual Studio Build Tools)

### البناء / Build

```bash
# تثبيت التبعيات
npm install

# تشغيل وضع التطوير
npm run electron:dev

# بناء للإنتاج
npm run electron:build

# بناء للويندوز فقط
npm run electron:build:win

# بناء لـ macOS فقط
npm run electron:build:mac

# بناء لـ Linux فقط
npm run electron:build:linux
```

## هيكل الملفات / File Structure

```
hospital-archive-system/
├── electron/              # Electron ملفات الرئيسية
│   ├── main.js           # الفيروس الرئيسي
│   └── preload.js        # Preload script
├── src/                  # كود التطبيق
│   ├── components/       # المكوّٖنات
│   ├── context/          # React Context
│   ├── hooks/            # Custom Hooks
│   ├── i18n/             # الترجمات
│   └── types/            # TypeScript الأنواع
├── public/               # الملفات العامة
├── dist/                 # ملفات البناء (للويب)
└── dist-electron/        # ملفات البناء (للإلكترون)
```

## قاعدة البيانات / Database

البيانات تُخزّن في قاعدة SQLite محلية:

- **Windows:** `%APPDATA%/hospital-archive-system/`
- **macOS:** `~/Library/Application Support/hospital-archive-system/`
- **Linux:** `~/.config/hospital-archive-system/`

## الرخصة / License

MIT License - الاستخدام التجاري والشخصي مسموح

## الدعم / Support

للدعم الفني أو الاستفسارات:
- البريد الإلكتروني: support@hospital-archive.com

---

## Development Mode

To run in development mode with hot reload:

```bash
npm run electron:dev
```

This will start the Vite dev server and Electron simultaneously.

## Production Build

To create a production build:

```bash
# Build for current platform
npm run electron:build

# Build for specific platforms
npm run electron:build:win    # Windows
npm run electron:build:mac    # macOS  
npm run electron:build:linux  # Linux
```

The built installers will be in the `dist-electron` folder.
