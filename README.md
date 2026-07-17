<div align="center">

# 📝 DailyNote
### Aplikasi Jurnal Harian Pribadi

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)

**Tugas Besar Mata Kuliah Pemrograman Mobile**
Institut Teknologi Garut — 2026

| Nama | NIM |
|------|-----|
| Agum Aidil Saepul Rohman | 2306010 |
| Yogi Sugiman | 2306089 |

</div>

---

## 📖 Tentang Aplikasi

**DailyNote** adalah aplikasi mobile jurnal harian pribadi yang memungkinkan pengguna untuk menulis, menyimpan, membaca, mengedit, dan menghapus catatan harian secara pribadi dan aman. Setiap pengguna memiliki akun sendiri sehingga catatan bersifat privat — data hanya bisa diakses oleh pemiliknya sendiri.

---

## ✨ Fitur Aplikasi

| No | Fitur | Keterangan |
|----|-------|------------|
| 1 | Login & Register | Daftar dan masuk menggunakan email+password atau Google Sign-In |
| 2 | Daftar Catatan | Menampilkan semua catatan milik user secara realtime |
| 3 | Buat Catatan | Form input judul dan isi catatan, tersimpan otomatis ke Firestore |
| 4 | Detail Catatan | Membaca isi catatan secara lengkap beserta tanggal |
| 5 | Edit Catatan | Mengubah judul dan isi catatan yang sudah ada |
| 6 | Hapus Catatan | Menghapus catatan dengan konfirmasi popup |
| 7 | Logout | Keluar dari akun dengan konfirmasi popup |

### Popup Interaktif
- 🔔 **Popup Konfirmasi Logout** — muncul sebelum user keluar
- 🗑️ **Popup Konfirmasi Hapus** — muncul sebelum catatan dihapus
- ✅ **Popup Berhasil Diedit** — notifikasi setelah catatan berhasil diubah

---

## 🛠️ Tech Stack

| Teknologi | Fungsi |
|-----------|--------|
| Flutter (Dart) | Framework utama aplikasi mobile |
| Firebase Authentication | Login/Register (Email & Google Sign-In) |
| Cloud Firestore | Database realtime untuk menyimpan catatan |
| FlutterFire CLI | Menghubungkan Flutter ke Firebase |
| `google_sign_in` | Login Google di Android |
| `intl` | Format tanggal Bahasa Indonesia |

---

## 🎨 Desain (Figma)

Rancangan UI/UX aplikasi DailyNote dapat dilihat pada link Figma berikut:

🔗 **[DailyNote — Figma Design](https://www.figma.com/design/7ghdnooVwVbkssdAHnqlr0/DailyNote?node-id=1-181&t=X1GxtBE2SQvIDHnx-1)**

---

## 📱 Screenshot Aplikasi

<div align="center">

### Autentikasi

| Login | Register | Sign in Google |
|:---:|:---:|:---:|
| ![Login](screenshots/Login.png) | ![Register](screenshots/Register.png) | ![Sign in Google](screenshots/Sign%20in%20Google.png) |

### Beranda & Catatan

| Dashboard | Tambah Catatan | Detail Catatan |
|:---:|:---:|:---:|
| ![Dashboard](screenshots/Dashboard.png) | ![Tambah Catatan](screenshots/Tambah_Catatan.png) | ![Detail Catatan](screenshots/Detail_Cacatan.png) |

| Edit Catatan | Notifikasi Edit Catatan | Dashboard setelah Tambah |
|:---:|:---:|:---:|
| ![Edit Catatan](screenshots/Edit_Catatan.png) | ![Notifikasi Edit Catatan](screenshots/Notifikasi_Edit_Cacatan.png) | ![Dashboard Update After Tambah Catatan](screenshots/Dashboard_Update_After_Tambah_Catatan.png) |

### Hapus Catatan

| Konfirmasi Hapus | Dashboard setelah Hapus |
|:---:|:---:|
| ![Konfirmasi Catatan Dihapus](screenshots/Konfirmasi_Catatan_Dihapus.png) | ![Dashboard Update After Hapus Catatan](screenshots/Dashboard_Update_After_Hapus_Catatan.png) |

</div>

---

## 📐 Perancangan Aplikasi

### Alur Aplikasi

```
Buka Aplikasi
     ↓
Cek Status Login (Firebase Auth otomatis)
     ├── Belum Login → Halaman Login
     │        ├── Login Email/Password
     │        ├── Login Google
     │        └── Daftar → Halaman Register
     │
     └── Sudah Login → Halaman Beranda
              ├── Tap + → Buat Catatan → Simpan → Beranda
              ├── Tap Catatan → Detail Catatan
              │        ├── Tap Edit → Edit Catatan → Popup Sukses → Beranda
              │        └── Tap Hapus → Popup Konfirmasi → Hapus → Beranda
              └── Tap Keluar → Popup Konfirmasi → Logout → Login
```

### Struktur Database Firestore

```
firestore/
├── users/
│   └── {userId}/
│       ├── name          → Nama user
│       ├── email         → Email user
│       ├── loginMethod   → "email" atau "google"
│       └── createdAt     → Tanggal daftar
│
└── journals/
    └── {journalId}/
        ├── userId        → UID pemilik (kunci keamanan)
        ├── title         → Judul catatan
        ├── content       → Isi catatan
        ├── createdAt     → Waktu dibuat
        └── updatedAt     → Waktu terakhir diedit
```

### Struktur Project

```
dailynote/
├── assets/
│   └── images/
│       └── Logo.png
├── lib/
│   ├── main.dart                    → Entry point + AuthGate
│   ├── firebase_options.dart        → Konfigurasi Firebase (generated)
│   ├── models/
│   │   └── note_model.dart          → Model data catatan
│   ├── services/
│   │   ├── auth_service.dart        → Login, register, Google, logout
│   │   └── note_service.dart        → CRUD catatan ke Firestore
│   ├── screens/
│   │   ├── login_screen.dart        → Halaman Login
│   │   ├── register_screen.dart     → Halaman Register
│   │   ├── home_screen.dart         → Halaman Beranda
│   │   ├── detail_screen.dart       → Detail Catatan
│   │   ├── create_note_screen.dart  → Buat Catatan Baru
│   │   └── edit_note_screen.dart    → Edit Catatan
│   └── widgets/
│       └── dialogs.dart             → 3 popup dialog
├── firestore.rules                  → Security Rules Firestore
└── pubspec.yaml                     → Dependencies project
```

---

## 🚀 Cara Instalasi & Menjalankan Project

### A. Software yang Dibutuhkan

Install semua software berikut sesuai urutan:

#### 1. Git
- Download: https://git-scm.com
- Install: next-next-finish
- Cek: `git --version`

#### 2. VS Code
- Download: https://code.visualstudio.com
- Install: next-next-finish
- Buka VS Code → Extensions → install **Flutter** dan **Dart**

#### 3. Flutter SDK
- Download: https://docs.flutter.dev/get-started/install/windows
- Extract ke `C:\flutter`
- Tambahkan `C:\flutter\bin` ke PATH Windows
- Cek instalasi:
```bash
flutter doctor
```

#### 4. JDK 17
- Download: https://adoptium.net → pilih **JDK 17**, Windows, x64, MSI
- Install: next-next-finish
- Cek: `java -version`

#### 5. Node.js
- Download: https://nodejs.org → pilih versi **LTS**
- Install: next-next-finish
- Cek: `node --version`

#### 6. Firebase CLI
```bash
npm install -g firebase-tools
```

#### 7. FlutterFire CLI
```bash
dart pub global activate flutterfire_cli
```

Tambahkan ke PATH (Windows):
```bash
$env:PATH += ";C:\Users\<nama_user>\AppData\Local\Pub\Cache\bin"
```

---

### B. Setup Firebase Console

1. Buka https://console.firebase.google.com → **Add project** → beri nama **DailyNote**

2. **Aktifkan Authentication:**
   - Klik Authentication → Get started
   - Sign-in method → aktifkan **Email/Password** → Save
   - Sign-in method → aktifkan **Google** → isi support email → Save

3. **Aktifkan Firestore:**
   - Klik Firestore Database → Create database
   - Pilih **Production mode** → Next
   - Region: **asia-southeast1 (Singapore)** → Done

4. **Pasang Security Rules:**
   - Klik tab **Rules** → hapus semua isinya → paste kode berikut → **Publish**:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
    }
    match /journals/{journalId} {
      allow read, update, delete: if
        request.auth != null &&
        resource.data.userId == request.auth.uid;
      allow create: if
        request.auth != null &&
        request.resource.data.userId == request.auth.uid;
    }
  }
}
```

5. **Buat Composite Index:**
   - Klik tab **Indexes** → Add index → Create structured index
   - Collection ID: `journals`
   - Field 1: `userId` → Ascending
   - Field 2: `createdAt` → Descending
   - Query scope: Collection → **Save**
   - Tunggu status **Enabled**

---

### C. Setup Project

1. **Clone atau copy project ke lokal**

2. **Buka folder project di VS Code**

3. **Hubungkan ke Firebase:**
```bash
firebase login
flutterfire configure
```
- Pilih project: **DailyNote**
- Pilih platform: **android** dan **web**
- File `lib/firebase_options.dart` akan dibuat otomatis

4. **Update `lib/main.dart`** — tambahkan:
```dart
import 'firebase_options.dart';

// ubah baris initializeApp menjadi:
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
```

5. **Install dependencies:**
```bash
flutter pub get
```

6. **Jalankan aplikasi:**
```bash
flutter run
```
Pilih **Chrome** untuk test di browser.

---

### D. Build APK Android

1. **Dapatkan SHA-1 Fingerprint:**
```bash
cd android
./gradlew signingReport
```
Salin nilai **SHA1** pada `Variant: debug`.

2. **Daftarkan SHA-1 ke Firebase:**
   - Firebase Console → ⚙️ Project Settings → General
   - Scroll ke **Your apps** → Android → **Add fingerprint**
   - Paste SHA-1 → Save
   - Download ulang `google-services.json` → letakkan di `android/app/`

3. **Build APK:**
```bash
cd ..
flutter build apk --release
```

4. **Hasil APK:**
```
build/app/outputs/flutter-apk/app-release.apk
```
Transfer ke HP Android → install → izinkan sumber tidak dikenal → selesai.

---

## 🐞 Troubleshooting

| Error | Penyebab | Solusi |
|-------|----------|--------|
| `PromiseJsImpl not found` | Versi Firebase tidak kompatibel | Update ke firebase_core ^3.0.0, firebase_auth ^5.0.0 |
| `failed-precondition: requires an index` | Composite index belum dibuat | Buat index di Firestore Console |
| Login Google gagal di web | Package google_sign_in tidak support web | Sudah dihandle dengan `signInWithPopup` untuk kIsWeb |
| `JAVA_HOME is not set` | JDK belum terinstall | Install JDK 17 dari Adoptium |
| Logout tidak kembali ke Login | GoogleSignIn().signOut() bermasalah di web | Gunakan hanya `_auth.signOut()` |
| Layar hitam saat hapus catatan | Dua Navigator.pop() berurutan di Android | Gunakan hanya satu Navigator.pop() |

---

## 👥 Tim Pengembang

| Nama | NIM | GitHub |
|------|-----|--------|
| Agum Aidil Saepul Rohman | 2306010 | - |
| Yogi Sugiman | 2306089 | [@Yogssss28](https://github.com/Yogssss28) |

**Institut Teknologi Garut — Mata Kuliah Pemrograman Mobile — 2026**
