# 🌿 Jaga Lingkungan - Aplikasi Pelaporan Lingkungan

[![Status](https://img.shields.io/badge/status-active-success.svg)]()
[![Backend](https://img.shields.io/badge/backend-Go-00ADD8.svg)]()
[![Mobile](https://img.shields.io/badge/mobile-Flutter-02569B.svg)]()
[![Database](https://img.shields.io/badge/database-PostgreSQL-336791.svg)]()
[![License](https://img.shields.io/badge/license-MIT-blue.svg)]()

> Platform digital untuk memudahkan masyarakat melaporkan masalah lingkungan dan memantau penanganannya secara real-time.

cd /Users/fransiskus/Documents/Project/App_JagaLingkungan
## jalakan backend
 docker-compose up -d 

## 🚀 Status Backend

✅ **Backend sudah berjalan dan siap digunakan!**

- **API URL**: http://localhost:8080
- **Database**: PostgreSQL (port 5433)
- **Database Name**: jaga_lingkungan_db
- **Status**: Running ✓

**Akun Default yang Tersedia:**
- Admin: `admin@jaga.id` / `admin123`
- Petugas: `petugas@jaga.id` / `petugas123`

**Quick Test:**
```bash
curl http://localhost:8080/ping
# Response: {"message":"pong"}
```

---

## 📋 Daftar Isi

- [Tentang Proyek](#-tentang-proyek)
- [Fitur Utama](#-fitur-utama)
- [Teknologi yang Digunakan](#-teknologi-yang-digunakan)
- [Prasyarat](#-prasyarat)
- [Instalasi & Setup](#-instalasi--setup)
- [Cara Menjalankan Aplikasi](#-cara-menjalankan-aplikasi)
- [Akun Default](#-akun-default)
- [Panduan Penggunaan](#-panduan-penggunaan)
- [Dokumentasi API](#-dokumentasi-api)
- [Struktur Proyek](#-struktur-proyek)
- [Testing](#-testing)
- [Troubleshooting](#-troubleshooting)
- [Deployment](#-deployment)
- [Kontribusi](#-kontribusi)
- [Lisensi](#-lisensi)

---

## 🎯 Tentang Proyek

**Jaga Lingkungan** adalah aplikasi mobile berbasis Flutter dengan backend Go yang memungkinkan:

- **Warga** untuk melaporkan masalah lingkungan (sampah, polusi, kerusakan fasilitas, dll)
- **Petugas Lapangan** untuk mengelola dan menindaklanjuti laporan
- **Admin** untuk memantau statistik dan mengelola konten edukasi

Aplikasi ini bertujuan untuk meningkatkan partisipasi masyarakat dalam menjaga kebersihan dan kelestarian lingkungan melalui sistem pelaporan yang mudah dan transparan.

### 🎨 Screenshot

```
[Welcome Screen] → [Login] → [Home] → [Create Report] → [Report List]
```

---

## ✨ Fitur Utama

### 👥 Untuk Warga (Citizen)
- ✅ Registrasi dan login akun
- ✅ Membuat laporan lingkungan dengan foto dan lokasi GPS
- ✅ Melihat riwayat laporan yang dibuat
- ✅ Memantau status penanganan laporan (Pending, Diproses, Selesai)
- ✅ Mengakses konten edukasi lingkungan
- ✅ Mengedit profil pengguna

### 👮 Untuk Petugas Lapangan (Officer)
- ✅ Login dengan akun petugas
- ✅ Melihat semua laporan dari warga
- ✅ Mengupdate status laporan
- ✅ Menambahkan feedback pada laporan
- ✅ Assign laporan ke diri sendiri
- ✅ Filter laporan berdasarkan status

### 👨‍💼 Untuk Admin
- ✅ Login dengan akun admin
- ✅ Dashboard dengan statistik lengkap
- ✅ Melihat total laporan dan breakdown per status
- ✅ Melihat jumlah pengguna terdaftar
- ✅ Membuat dan mengelola konten edukasi
- ✅ Manajemen semua laporan

---

## 🛠 Teknologi yang Digunakan

### Backend
- **Go 1.21+** - Bahasa pemrograman
- **Gin Framework** - Web framework
- **GORM** - ORM untuk database
- **PostgreSQL** - Database
- **JWT** - Authentication
- **bcrypt** - Password hashing

### Mobile
- **Flutter 3.x** - Framework mobile
- **Dart** - Bahasa pemrograman
- **Provider** - State management
- **HTTP** - API calls
- **Geolocator** - GPS location
- **Flutter Map** - Map display
- **Shared Preferences** - Local storage

### Tools
- **Git** - Version control
- **VSCode** - Code editor
- **Android Studio / Xcode** - Mobile development

---

## 📦 Prasyarat

Sebelum memulai, pastikan Anda telah menginstall:

### Untuk Backend
- [Go](https://go.dev/doc/install) (versi 1.21 atau lebih baru)
  ```bash
  go version
  ```
- [PostgreSQL](https://www.postgresql.org/download/) (versi 12 atau lebih baru)
  ```bash
  psql --version
  ```
- [Docker](https://docs.docker.com/get-docker/) (opsional, untuk menjalankan PostgreSQL di container)
  ```bash
  docker --version
  ```

### Untuk Mobile
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (versi 3.x)
  ```bash
  flutter --version
  ```
- [Android Studio](https://developer.android.com/studio) (untuk Android)
- [Xcode](https://developer.apple.com/xcode/) (untuk iOS, hanya di macOS)

### Tools Tambahan
- Git untuk version control
- Text editor (VSCode, Android Studio, atau IntelliJ IDEA)

### Verifikasi Instalasi
```bash
# Cek Go
go version

# Cek Flutter
flutter doctor

# Cek Git
git --version
```

---

## 🚀 Instalasi & Setup

### 1️⃣ Clone Repository

```bash
git clone <repository-url>
cd App_JagaLingkungan
```

### 2️⃣ Setup Database PostgreSQL

**⚠️ Catatan Penting:** Proyek ini dikonfigurasi untuk menggunakan PostgreSQL di **port 5433** (bukan default 5432).

Ada beberapa cara untuk setup PostgreSQL:

#### Opsi A: Menggunakan PostgreSQL yang Sudah Ada (Recommended untuk Development)

Jika Anda sudah memiliki PostgreSQL yang berjalan di port 5433 (misalnya menggunakan Postgres.app):

1. **Pastikan PostgreSQL berjalan di port 5433**
   ```bash
   lsof -Pi :5433 -sTCP:LISTEN
   ```

2. **Buat database jika belum ada**
   ```bash
   # Login ke PostgreSQL di port 5433
   psql -h localhost -p 5433 -U postgres
   
   # Buat database
   CREATE DATABASE jaga_lingkungan_db;
   
   # Keluar
   \q
   ```

3. **Atau gunakan script start-backend.sh** yang akan otomatis membuat database jika belum ada

#### Opsi B: Menggunakan Docker

1. Pastikan Docker sudah terinstall
2. Edit `docker-compose.yml` untuk menggunakan port 5433:
   ```yaml
   services:
     postgres:
       ports:
         - "5433:5432"  # Map port 5433 host ke 5432 container
   ```
3. Jalankan PostgreSQL dengan docker-compose:
   ```bash
   docker-compose up -d postgres
   ```
4. Database akan berjalan di `localhost:5433`

#### Opsi C: Install PostgreSQL Lokal Baru

1. Install PostgreSQL dari [postgresql.org](https://www.postgresql.org/download/)
2. Konfigurasi PostgreSQL untuk berjalan di port 5433:
   ```bash
   # Edit postgresql.conf
   # Ubah: port = 5433
   ```
3. Restart PostgreSQL
4. Buat database baru:
   ```bash
   # Login ke PostgreSQL
   psql -h localhost -p 5433 -U postgres
   
   # Buat database
   CREATE DATABASE jaga_lingkungan_db;
   
   # Keluar
   \q
   ```

**Verifikasi Setup Database:**
```bash
# Test koneksi ke database
psql -h localhost -p 5433 -U postgres -d jaga_lingkungan_db -c "SELECT version();"
```

### 3️⃣ Setup Backend

#### a. Masuk ke direktori backend
```bash
cd backend
```

#### b. Install dependencies Go
```bash
go mod download
```

#### c. Konfigurasi Database

Copy file `.env.example` menjadi `.env` (opsional):
```bash
cp .env.example .env
```

Atau set environment variables:
```bash
export DB_HOST=localhost
export DB_PORT=5432
export DB_USER=postgres
export DB_PASSWORD=postgres
export DB_NAME=jaga_lingkungan
export DB_SSLMODE=disable
```

**Konfigurasi Default (jika tidak set environment variables):**
- Host: `localhost`
- Port: `5432`
- User: `postgres`
- Password: `postgres`
- Database: `jaga_lingkungan`
- SSL Mode: `disable`

#### d. Jalankan backend server
```bash
go run cmd/api/main.go
```

Server akan berjalan di `http://localhost:8080`

#### e. Verifikasi backend berjalan
```bash
curl http://localhost:8080/ping
# Response: {"message":"pong"}
```

**Catatan:** 
- Database tables akan dibuat otomatis saat pertama kali dijalankan (auto migration)
- Akun admin dan petugas default akan dibuat otomatis
- Folder `uploads/` untuk menyimpan foto akan dibuat otomatis

### 4️⃣ Setup Mobile App

#### a. Buka terminal baru dan masuk ke direktori mobile
```bash
cd mobile
```

#### b. Install dependencies Flutter
```bash
flutter pub get
```

#### c. Konfigurasi API Base URL

Buka file `lib/providers/auth_provider.dart` dan sesuaikan `baseUrl`:

```dart
final String baseUrl = "http://localhost:8080/api";
```

**Penting - Sesuaikan berdasarkan platform:**

| Platform | Base URL | Keterangan |
|----------|----------|------------|
| iOS Simulator | `http://localhost:8080/api` | Localhost langsung bisa diakses |
| Android Emulator | `http://10.0.2.2:8080/api` | 10.0.2.2 adalah alias untuk host machine |
| Physical Device | `http://192.168.x.x:8080/api` | Gunakan IP lokal komputer Anda |
| Web (Chrome) | `http://localhost:8080/api` | Localhost langsung bisa diakses |

**Cara mendapatkan IP lokal komputer:**
```bash
# macOS/Linux
ifconfig | grep "inet "

# Windows
ipconfig
```

#### d. Cek devices yang tersedia
```bash
flutter devices
```

#### e. Jalankan aplikasi
```bash
# iOS Simulator
flutter run -d <device-id>

# Android Emulator
flutter run -d android

# Chrome (Web)
flutter run -d chrome

# macOS Desktop
flutter run -d macos
```

---

## 🎮 Cara Menjalankan Aplikasi

### ⚡ Quick Start - Menjalankan Backend

Backend sudah dikonfigurasi dengan script otomatis untuk memudahkan development. Ikuti langkah berikut:

#### 1. Pastikan PostgreSQL Berjalan

Backend memerlukan PostgreSQL yang berjalan di **port 5433**. Pastikan database sudah aktif:

```bash
# Cek apakah PostgreSQL berjalan di port 5433
lsof -Pi :5433 -sTCP:LISTEN

# Jika menggunakan Postgres.app (macOS)
# Buka Postgres.app dan pastikan server berjalan di port 5433

# Jika menggunakan Homebrew
brew services list
```

#### 2. Jalankan Backend dengan Script (Cara Termudah) ⭐

Gunakan script `start-backend.sh` yang sudah disediakan:

```bash
# Berikan permission execute (hanya perlu sekali)
chmod +x start-backend.sh

# Jalankan backend
./start-backend.sh
```

**Script ini akan otomatis:**
- ✅ Mengecek koneksi PostgreSQL di port 5433
- ✅ Memverifikasi database `jaga_lingkungan_db` exists
- ✅ Membuat database jika belum ada (dengan konfirmasi)
- ✅ Set environment variables yang diperlukan
- ✅ Menjalankan backend server di port 8080
- ✅ Melakukan auto-migration untuk tables
- ✅ Membuat akun default (admin & petugas)

**Output yang diharapkan:**
```
🌿 ==========================================
   Jaga Lingkungan - Backend Starter
==========================================

📊 Database Configuration:
   Host: localhost
   Port: 5433
   Database: jaga_lingkungan_db
   User: postgres

🔍 Checking PostgreSQL connection...
✅ PostgreSQL is running on port 5433
🔍 Checking if database exists...
✅ Database 'jaga_lingkungan_db' exists

🚀 Starting Backend Server...
   API will be available at: http://localhost:8080
   Press Ctrl+C to stop

==========================================

Successfully connected to PostgreSQL database
Created default admin: admin@jaga.id / admin123
Created default officer: petugas@jaga.id / petugas123
Server starting on port 8080...
[GIN-debug] Listening and serving HTTP on :8080
```

#### 3. Verifikasi Backend Berjalan

Buka terminal baru dan test endpoint:

```bash
# Test health check
curl http://localhost:8080/ping

# Expected response:
# {"message":"pong"}
```

#### 4. Test Backend API

Setelah backend berjalan, Anda bisa test beberapa endpoint:

```bash
# Test health check
curl http://localhost:8080/ping

# Test login admin
curl -X POST http://localhost:8080/api/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "admin@jaga.id",
    "password": "admin123"
  }'

# Test login petugas
curl -X POST http://localhost:8080/api/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "petugas@jaga.id",
    "password": "petugas123"
  }'
```

**Response yang diharapkan dari login:**
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "role": "admin",
  "name": "Admin Jaga",
  "id": 1
}
```

#### 5. Akses Backend dari Browser

Anda juga bisa mengakses beberapa endpoint dari browser:

- **Health Check**: http://localhost:8080/ping
- **Uploaded Files**: http://localhost:8080/uploads/ (jika ada file yang di-upload)

#### 6. Stop Backend

Untuk menghentikan backend, tekan `Ctrl+C` di terminal yang menjalankan backend.

---

### 📝 Langkah-Langkah Menjalankan Backend - Panduan Lengkap

#### 🚀 Metode 1: Menggunakan Script Otomatis (Recommended) ⭐

Ini adalah cara termudah dan tercepat untuk menjalankan backend:

##### Langkah 1: Persiapan

```bash
# 1. Pastikan Anda berada di root directory project
cd /path/to/App_JagaLingkungan

# 2. Pastikan PostgreSQL berjalan di port 5433
lsof -Pi :5433 -sTCP:LISTEN

# Jika PostgreSQL tidak berjalan:
# - Buka Postgres.app (macOS) dan start server
# - Atau: brew services start postgresql@14
```

##### Langkah 2: Berikan Permission ke Script

```bash
# Berikan permission execute (hanya perlu dilakukan sekali)
chmod +x start-backend.sh

# Verifikasi permission
ls -la start-backend.sh
# Output: -rwxr-xr-x ... start-backend.sh
```

##### Langkah 3: Jalankan Script

```bash
# Jalankan backend dengan script
./start-backend.sh
```

##### Langkah 4: Tunggu Backend Siap

Script akan melakukan beberapa hal secara otomatis:

1. **Cek PostgreSQL Connection**
   ```
   🔍 Checking PostgreSQL connection...
   ✅ PostgreSQL is running on port 5433
   ```

2. **Cek/Buat Database**
   ```
   🔍 Checking if database exists...
   ✅ Database 'jaga_lingkungan_db' exists
   ```
   
   Jika database belum ada, script akan menanyakan apakah ingin membuat:
   ```
   ⚠️  Database 'jaga_lingkungan_db' not found
   Do you want to create it? (y/n)
   ```
   Ketik `y` dan Enter untuk membuat database.

3. **Start Backend Server**
   ```
   🚀 Starting Backend Server...
      API will be available at: http://localhost:8080
   ```

4. **Auto-Migration & Seed Data**
   ```
   Successfully connected to PostgreSQL database
   Created default admin: admin@jaga.id / admin123
   Created default officer: petugas@jaga.id / petugas123
   Server starting on port 8080...
   [GIN-debug] Listening and serving HTTP on :8080
   ```

##### Langkah 5: Verifikasi Backend Berjalan

Buka terminal baru (jangan tutup terminal yang menjalankan backend):

```bash
# Test 1: Health Check
curl http://localhost:8080/ping
# Expected: {"message":"pong"}

# Test 2: Login Admin
curl -X POST http://localhost:8080/api/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@jaga.id","password":"admin123"}'
# Expected: {"token":"...","role":"admin","name":"Admin Jaga","id":1}

# Test 3: Login Petugas
curl -X POST http://localhost:8080/api/login \
  -H "Content-Type: application/json" \
  -d '{"email":"petugas@jaga.id","password":"petugas123"}'
# Expected: {"token":"...","role":"officer","name":"Petugas Jaga","id":2}
```

##### Langkah 6: Backend Siap Digunakan! ✅

Backend sekarang berjalan di:
- **API URL**: `http://localhost:8080`
- **Health Check**: `http://localhost:8080/ping`
- **API Endpoints**: `http://localhost:8080/api/*`

**Akun Default yang Tersedia:**
- Admin: `admin@jaga.id` / `admin123`
- Petugas: `petugas@jaga.id` / `petugas123`

##### Langkah 7: Stop Backend

Untuk menghentikan backend:
```bash
# Tekan Ctrl+C di terminal yang menjalankan backend
# Atau tutup terminal
```

---

#### 🔧 Metode 2: Menjalankan Manual (Tanpa Script)

Jika Anda ingin menjalankan backend tanpa script atau ingin custom konfigurasi:

##### Langkah 1: Set Environment Variables

```bash
# Set semua environment variables yang diperlukan
export DB_HOST=localhost
export DB_PORT=5433
export DB_USER=postgres
export DB_PASSWORD=postgres
export DB_NAME=jaga_lingkungan_db
export DB_SSLMODE=disable
export PORT=8080
```

**Atau buat file `.env` di direktori backend:**
```bash
cd backend
cat > .env << EOF
DB_HOST=localhost
DB_PORT=5433
DB_USER=postgres
DB_PASSWORD=postgres
DB_NAME=jaga_lingkungan_db
DB_SSLMODE=disable
PORT=8080
EOF
```

##### Langkah 2: Pastikan Database Ada

```bash
# Cek apakah database exists
psql -h localhost -p 5433 -U postgres -l | grep jaga_lingkungan_db

# Jika tidak ada, buat database
psql -h localhost -p 5433 -U postgres -c "CREATE DATABASE jaga_lingkungan_db;"
```

##### Langkah 3: Install Dependencies

```bash
cd backend
go mod download
```

##### Langkah 4: Jalankan Backend

```bash
# Dari direktori backend
go run cmd/api/main.go

# Atau dari root directory
cd backend && go run cmd/api/main.go
```

##### Langkah 5: Verifikasi

```bash
# Buka terminal baru
curl http://localhost:8080/ping
```

---

#### 📦 Metode 3: Build Binary dan Jalankan

Untuk production atau jika ingin binary yang bisa dijalankan:

##### Langkah 1: Build Binary

```bash
# Masuk ke direktori backend
cd backend

# Build binary
go build -o jaga-lingkungan cmd/api/main.go

# Verifikasi binary dibuat
ls -lh jaga-lingkungan
```

##### Langkah 2: Set Environment Variables

```bash
export DB_HOST=localhost
export DB_PORT=5433
export DB_USER=postgres
export DB_PASSWORD=postgres
export DB_NAME=jaga_lingkungan_db
export DB_SSLMODE=disable
export PORT=8080
```

##### Langkah 3: Jalankan Binary

```bash
# Dari direktori backend
./jaga-lingkungan

# Atau dengan path lengkap
/path/to/backend/jaga-lingkungan
```

##### Langkah 4: Jalankan sebagai Background Service (Optional)

```bash
# Jalankan di background dengan nohup
nohup ./jaga-lingkungan > backend.log 2>&1 &

# Cek process
ps aux | grep jaga-lingkungan

# Lihat logs
tail -f backend.log

# Stop service
pkill jaga-lingkungan
```

---

#### 🐳 Metode 4: Menggunakan Docker

##### Langkah 1: Pastikan Docker Terinstall

```bash
# Cek Docker version
docker --version
docker-compose --version
```

##### Langkah 2: Jalankan dengan Docker Compose

```bash
# Dari root directory project
docker-compose up -d

# Cek status containers
docker-compose ps

# Lihat logs
docker-compose logs -f backend
```

##### Langkah 3: Stop Docker Services

```bash
# Stop semua services
docker-compose down

# Stop dan hapus volumes (reset database)
docker-compose down -v
```

---

### 🔍 Konfigurasi Backend

Backend menggunakan environment variables untuk konfigurasi. Berikut adalah semua variabel yang tersedia:

| Variable | Default | Deskripsi | Contoh |
|----------|---------|-----------|--------|
| `DB_HOST` | `localhost` | Host database PostgreSQL | `localhost`, `db.example.com` |
| `DB_PORT` | `5432` | Port database PostgreSQL | `5432`, `5433` |
| `DB_USER` | `postgres` | Username database | `postgres`, `admin` |
| `DB_PASSWORD` | `postgres` | Password database | `postgres`, `your-password` |
| `DB_NAME` | `jaga_lingkungan` | Nama database | `jaga_lingkungan`, `jaga_lingkungan_db` |
| `DB_SSLMODE` | `disable` | SSL mode untuk koneksi database | `disable`, `require`, `verify-full` |
| `PORT` | `8080` | Port untuk backend server | `8080`, `3000`, `8000` |

**Catatan Penting:**
- ⚠️ Proyek ini dikonfigurasi untuk menggunakan PostgreSQL di **port 5433** (bukan default 5432)
- ⚠️ Database name: `jaga_lingkungan_db` (bukan `jaga_lingkungan`)
- ✅ Script `start-backend.sh` sudah mengatur semua environment variables yang benar
- ✅ Jika environment variables tidak di-set, backend akan menggunakan default values

---

### ✨ Fitur Auto-Setup Backend

Saat backend pertama kali dijalankan, akan otomatis melakukan:

#### 1. Koneksi ke PostgreSQL
```
Successfully connected to PostgreSQL database
```
- Menggunakan konfigurasi dari environment variables
- Menampilkan pesan sukses jika koneksi berhasil
- Menampilkan error jika koneksi gagal

#### 2. Auto-Migration Database
```
Auto-migrating database tables...
✅ Table 'users' created/updated
✅ Table 'reports' created/updated
✅ Table 'education' created/updated
```
- Membuat tabel `users` jika belum ada
- Membuat tabel `reports` jika belum ada
- Membuat tabel `education` jika belum ada
- Update schema jika ada perubahan model

#### 3. Seed Data Default
```
Created default admin: admin@jaga.id / admin123
Created default officer: petugas@jaga.id / petugas123
```
- Membuat akun admin jika belum ada
- Membuat akun petugas jika belum ada
- Skip jika akun sudah ada (tidak duplicate)

#### 4. Setup Folder Uploads
```
✅ Uploads folder ready: ./uploads
```
- Membuat folder `uploads/` untuk menyimpan foto
- Folder ini akan di-serve di `/uploads/` endpoint
- Accessible via: `http://localhost:8080/uploads/filename.jpg`

---

### 🧪 Testing Backend

Setelah backend berjalan, test dengan berbagai cara:

#### Test dengan cURL

```bash
# 1. Health Check
curl http://localhost:8080/ping
# Response: {"message":"pong"}

# 2. Login Admin
curl -X POST http://localhost:8080/api/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@jaga.id","password":"admin123"}'
# Response: {"token":"eyJ...","role":"admin","name":"Admin Jaga","id":1}

# 3. Login Petugas
curl -X POST http://localhost:8080/api/login \
  -H "Content-Type: application/json" \
  -d '{"email":"petugas@jaga.id","password":"petugas123"}'
# Response: {"token":"eyJ...","role":"officer","name":"Petugas Jaga","id":2}

# 4. Register User Baru
curl -X POST http://localhost:8080/api/register \
  -H "Content-Type: application/json" \
  -d '{
    "name":"Test User",
    "email":"test@example.com",
    "password":"test123",
    "phone":"08123456789"
  }'
# Response: {"message":"Registration successful"}

# 5. Get Profile (perlu token dari login)
TOKEN="your-token-here"
curl -X GET http://localhost:8080/api/profile \
  -H "Authorization: Bearer $TOKEN"

# 6. Get Reports (perlu token dari login)
curl -X GET http://localhost:8080/api/reports \
  -H "Authorization: Bearer $TOKEN"

# 7. Create Report (perlu token dari login)
curl -X POST http://localhost:8080/api/reports \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "title":"Sampah Menumpuk",
    "description":"Tumpukan sampah di jalan raya",
    "category":"Sampah",
    "location":"Jl. Sudirman No. 123",
    "latitude":-6.2088,
    "longitude":106.8456
  }'
```

#### Test dengan Browser

Buka browser dan akses:

1. **Health Check**: http://localhost:8080/ping
2. **Uploaded Files**: http://localhost:8080/uploads/

#### Test dengan Postman

1. Import collection dari dokumentasi API
2. Set base URL: `http://localhost:8080/api`
3. Test semua endpoints

---

### 🔧 Troubleshooting Backend

#### Problem 1: Backend tidak bisa start - Port 8080 sudah digunakan

**Error:**
```
bind: address already in use
```

**Solusi:**
```bash
# macOS/Linux - Cek process yang menggunakan port 8080
lsof -ti:8080

# Kill process di port 8080
lsof -ti:8080 | xargs kill -9

# Windows
netstat -ano | findstr :8080
taskkill /PID <PID> /F

# Atau ubah port di environment variable
export PORT=8081
./start-backend.sh
```

#### Problem 2: Tidak bisa connect ke database

**Error:**
```
Failed to connect to database
connection refused
```

**Solusi:**

**Step 1: Cek PostgreSQL berjalan**
```bash
# Cek PostgreSQL di port 5433
lsof -Pi :5433 -sTCP:LISTEN

# Jika tidak ada output, PostgreSQL tidak berjalan
```

**Step 2: Start PostgreSQL**
```bash
# Menggunakan Postgres.app (macOS)
# 1. Buka Postgres.app
# 2. Klik "Start" atau "Initialize"
# 3. Pastikan server berjalan di port 5433

# Menggunakan Homebrew (macOS)
brew services start postgresql@14

# Linux
sudo systemctl start postgresql

# Docker
docker-compose up -d postgres
```

**Step 3: Verifikasi koneksi**
```bash
# Test koneksi ke PostgreSQL
psql -h localhost -p 5433 -U postgres -c "SELECT version();"

# Jika berhasil, akan menampilkan versi PostgreSQL
```

#### Problem 3: Database tidak ada

**Error:**
```
database "jaga_lingkungan_db" does not exist
```

**Solusi:**

**Opsi 1: Gunakan script (otomatis)**
```bash
# Script akan menanyakan apakah ingin membuat database
./start-backend.sh
# Ketik 'y' saat ditanya
```

**Opsi 2: Buat manual**
```bash
# Buat database manual
psql -h localhost -p 5433 -U postgres -c "CREATE DATABASE jaga_lingkungan_db;"

# Verifikasi database dibuat

---

### Opsi Alternatif: Menjalankan dengan Docker

#### Menjalankan Semua Services dengan Docker Compose

1. Pastikan Docker dan Docker Compose sudah terinstall
2. Jalankan semua services:
   ```bash
   docker-compose up -d
   ```
3. Services yang akan berjalan:
   - PostgreSQL di `localhost:5432`
   - Backend API di `localhost:8080`

4. Cek status containers:
   ```bash
   docker-compose ps
   ```

5. Lihat logs:
   ```bash
   # Semua services
   docker-compose logs -f
   
   # Backend saja
   docker-compose logs -f backend
   
   # PostgreSQL saja
   docker-compose logs -f postgres
   ```

6. Stop services:
   ```bash
   docker-compose down
   ```

7. Stop dan hapus volumes (reset database):
   ```bash
   docker-compose down -v
   ```


### Menjalankan Mobile App

#### Untuk iOS Simulator (macOS only)

1. Buka Simulator app
2. Pilih device (contoh: iPhone 16)
3. Buka terminal baru
4. Masuk ke direktori mobile:
   ```bash
   cd mobile
   ```
5. Jalankan app:
   ```bash
   flutter run
   ```

#### Untuk Android Emulator

1. Buka Android Studio
2. Start Android Emulator (AVD Manager)
3. Buka terminal
4. Masuk ke direktori mobile:
   ```bash
   cd mobile
   ```
5. Jalankan app:
   ```bash
   flutter run -d android
   ```

#### Untuk Chrome (Web)

```bash
cd mobile
flutter run -d chrome
```

#### Untuk Physical Device

1. Aktifkan USB Debugging di device Android
2. Atau aktifkan Developer Mode di iPhone
3. Hubungkan device ke komputer
4. Pastikan device terdeteksi:
   ```bash
   flutter devices
   ```
5. Jalankan app:
   ```bash
   flutter run
   ```

### Hot Reload (Development)

Saat aplikasi berjalan, Anda bisa menggunakan:
- **r** - Hot reload (apply perubahan code tanpa restart)
- **R** - Hot restart (restart aplikasi)
- **q** - Quit (stop aplikasi)
- **h** - Help (lihat semua command)

---

## 🔑 Akun Default

Aplikasi sudah dilengkapi dengan akun default untuk testing:

### 👨‍💼 Admin
```
Email: admin@jaga.id
Password: admin123
Role: Administrator
```
**Akses:**
- Dashboard statistik
- Manajemen semua laporan
- Buat konten edukasi
- Lihat semua pengguna

### 👮 Petugas Lapangan
```
Email: petugas@jaga.id
Password: petugas123
Role: Field Officer
```
**Akses:**
- Lihat semua laporan
- Update status laporan
- Assign laporan
- Tambah feedback

### 👥 Warga (Test Account)
```
Email: testuser@example.com
Password: test123
Role: Citizen
```
**Akses:**
- Buat laporan
- Lihat riwayat laporan
- Lihat konten edukasi
- Update profil

**Catatan:** 
- Anda juga bisa membuat akun warga baru melalui fitur registrasi di aplikasi
- Akun default dibuat otomatis saat pertama kali backend dijalankan

---

## 📖 Panduan Penggunaan

### Untuk Warga (Citizen)

#### 1. Registrasi Akun Baru
1. Buka aplikasi
2. Pilih **"Masuk sebagai Warga"**
3. Tap **"Daftar"** di bagian bawah
4. Isi form registrasi:
   - Nama lengkap
   - Email
   - Password
   - Nomor telepon
5. Tap **"Daftar"**
6. Login dengan akun yang baru dibuat

#### 2. Membuat Laporan
1. Login sebagai warga
2. Di home screen, tap **"Buat Laporan"**
3. Isi form laporan:
   - **Judul**: Judul singkat masalah (contoh: "Sampah Menumpuk di Jalan Raya")
   - **Deskripsi**: Penjelasan detail masalah
   - **Kategori**: Pilih kategori (Sampah, Polusi Udara, Polusi Air, Kerusakan Fasilitas, Lainnya)
   - **Lokasi**: Masukkan alamat atau gunakan GPS
   - **Foto**: Upload foto masalah (opsional)
4. Tap **"Kirim Laporan"**
5. Laporan akan dibuat dengan status **"Pending"**

#### 3. Melihat Riwayat Laporan
1. Di home screen, scroll ke bawah
2. Lihat daftar laporan yang pernah dibuat
3. Tap laporan untuk melihat detail
4. Cek status laporan:
   - 🟡 **Pending**: Menunggu ditindaklanjuti
   - 🔵 **Diproses**: Sedang ditangani petugas
   - 🟢 **Selesai**: Sudah selesai ditangani

#### 4. Mengakses Konten Edukasi
1. Di home screen, tap menu **"Edukasi"**
2. Browse artikel edukasi lingkungan
3. Tap artikel untuk membaca detail

#### 5. Edit Profil
1. Tap icon profil di pojok kanan atas
2. Pilih **"Edit Profil"**
3. Update nama atau nomor telepon
4. Tap **"Simpan"**

### Untuk Petugas Lapangan (Officer)

#### 1. Login
1. Buka aplikasi
2. Pilih **"Masuk sebagai Petugas"**
3. Login dengan kredensial petugas

#### 2. Melihat Laporan
1. Setelah login, Anda akan melihat daftar semua laporan
2. Laporan ditampilkan dengan informasi:
   - Judul dan deskripsi
   - Nama pelapor
   - Lokasi
   - Status
   - Tanggal dibuat

#### 3. Mengelola Laporan
1. Tap laporan untuk melihat detail
2. Update status laporan:
   - Ubah dari **Pending** → **Diproses** saat mulai menangani
   - Ubah dari **Diproses** → **Selesai** saat selesai ditangani
3. Tambahkan feedback atau catatan
4. Assign laporan ke diri sendiri

#### 4. Filter Laporan
1. Gunakan filter untuk melihat laporan berdasarkan status
2. Filter berdasarkan kategori
3. Urutkan berdasarkan tanggal

### Untuk Admin

#### 1. Login
1. Buka aplikasi
2. Pilih **"Masuk sebagai Admin"**
3. Login dengan kredensial admin

#### 2. Melihat Dashboard
1. Setelah login, Anda akan melihat dashboard dengan statistik:
   - Total laporan
   - Laporan pending
   - Laporan diproses
   - Laporan selesai
   - Total pengguna terdaftar

#### 3. Mengelola Laporan
1. Tap **"Kelola Laporan"**
2. Lihat semua laporan dari semua warga
3. Update status laporan
4. Hapus laporan jika diperlukan

#### 4. Membuat Konten Edukasi
1. Tap **"Konten Edukasi"**
2. Tap tombol **"+"** untuk tambah konten baru
3. Isi form:
   - Judul artikel
   - Konten/isi artikel
   - Kategori
4. Tap **"Simpan"**
5. Konten akan muncul di menu edukasi untuk semua pengguna

#### 5. Manajemen Pengguna
1. Tap **"Kelola Pengguna"**
2. Lihat daftar semua pengguna
3. Lihat detail pengguna
4. Ubah role pengguna jika diperlukan

---

## 🔌 Dokumentasi API

Base URL: `http://localhost:8080/api`

### 📊 Ringkasan Endpoints

Backend menyediakan endpoints berikut:

| Method | Endpoint | Auth Required | Role | Deskripsi |
|--------|----------|---------------|------|-----------|
| GET | `/ping` | ❌ | - | Health check |
| POST | `/api/register` | ❌ | - | Registrasi warga baru |
| POST | `/api/login` | ❌ | - | Login semua role |
| GET | `/api/reports` | ✅ | All | Get semua laporan |
| POST | `/api/reports` | ✅ | Citizen | Buat laporan baru |
| GET | `/api/education` | ✅ | All | Get konten edukasi |
| POST | `/api/education` | ✅ | Admin | Buat konten edukasi |
| GET | `/api/stats` | ✅ | Admin | Dashboard statistik |
| PUT | `/api/users/profile` | ✅ | All | Update profil |
| POST | `/api/upload` | ✅ | All | Upload gambar |

### Authentication

#### Register (Warga)
```http
POST /api/register
Content-Type: application/json

{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123",
  "phone": "08123456789"
}
```

**Response:**
```json
{
  "message": "Registration successful"
}
```

#### Login
```http
POST /api/login
Content-Type: application/json

{
  "email": "admin@jaga.id",
  "password": "admin123"
}
```

**Response:**
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "role": "admin",
  "name": "Admin Jaga",
  "id": 1
}
```

### Reports

#### Get All Reports
```http
GET /api/reports
Authorization: Bearer <token>
```

**Response:**
```json
[
  {
    "id": 1,
    "title": "Sampah Menumpuk",
    "description": "Tumpukan sampah di jalan raya",
    "category": "Sampah",
    "location": "Jl. Sudirman No. 123",
    "latitude": -6.2088,
    "longitude": 106.8456,
    "status": "Pending",
    "image_url": "/uploads/1234567890_photo.jpg",
    "user_id": 2,
    "user": {
      "id": 2,
      "name": "John Doe",
      "email": "john@example.com"
    },
    "created_at": "2025-12-08T20:00:00Z"
  }
]
```

#### Create Report
```http
POST /api/reports
Authorization: Bearer <token>
Content-Type: application/json

{
  "title": "Sampah Menumpuk di Jalan Raya",
  "description": "Terdapat tumpukan sampah yang tidak diangkut selama 3 hari",
  "category": "Sampah",
  "location": "Jl. Sudirman No. 123",
  "latitude": -6.2088,
  "longitude": 106.8456,
  "image_url": "/uploads/photo.jpg"
}
```

**Response:**
```json
{
  "id": 1,
  "title": "Sampah Menumpuk di Jalan Raya",
  "status": "Pending",
  "user_id": 2,
  "created_at": "2025-12-08T20:00:00Z"
}
```

### Education

#### Get Education Content
```http
GET /api/education
Authorization: Bearer <token>
```

**Response:**
```json
[
  {
    "id": 1,
    "title": "Cara Memilah Sampah",
    "content": "Sampah organik dan anorganik harus dipisahkan...",
    "category": "Pengelolaan Sampah",
    "created_at": "2025-12-08T20:00:00Z"
  }
]
```

#### Create Education Content (Admin Only)
```http
POST /api/education
Authorization: Bearer <admin-token>
Content-Type: application/json

{
  "title": "Cara Memilah Sampah",
  "content": "Sampah organik dan anorganik harus dipisahkan untuk memudahkan daur ulang.",
  "category": "Pengelolaan Sampah"
}
```

### Statistics

#### Get Dashboard Stats (Admin Only)
```http
GET /api/stats
Authorization: Bearer <admin-token>
```

**Response:**
```json
{
  "total_reports": 150,
  "pending": 45,
  "processing": 60,
  "done": 45,
  "total_users": 1250
}
```

### User Profile

#### Update Profile
```http
PUT /api/users/profile
Authorization: Bearer <token>
Content-Type: application/json

{
  "name": "John Doe Updated",
  "phone": "08199999999"
}
```

**Response:**
```json
{
  "message": "Profile updated",
  "user": {
    "id": 2,
    "name": "John Doe Updated",
    "email": "john@example.com",
    "phone": "08199999999",
    "role": "citizen"
  }
}
```

### File Upload

#### Upload Image
```http
POST /api/upload
Authorization: Bearer <token>
Content-Type: multipart/form-data

file: <binary-data>
```

**Response:**
```json
{
  "url": "/uploads/1234567890_photo.jpg"
}
```

### Health Check

#### Ping
```http
GET /ping
```

**Response:**
```json
{
  "message": "pong"
}
```

---

## 📁 Struktur Proyek

```
App_JagaLingkungan/
│
├── backend/                          # Backend Go API
│   ├── cmd/
│   │   └── api/
│   │       └── main.go              # Entry point backend
│   ├── internal/
│   │   ├── config/                  # Konfigurasi
│   │   ├── database/                # Database setup
│   │   ├── handlers/                # Request handlers
│   │   ├── middleware/              # Middleware (auth, cors)
│   │   ├── models/                  # Data models
│   │   │   ├── user.go             # User model
│   │   │   ├── report.go           # Report model
│   │   │   └── education.go        # Education model
│   │   ├── repository/              # Database operations
│   │   └── services/                # Business logic
│   ├── uploads/                     # Uploaded images
│   ├── .env.example                 # Environment variables template
│   ├── Dockerfile                   # Docker configuration
│   ├── go.mod                       # Go dependencies
│   └── go.sum                       # Go checksums
│
├── mobile/                          # Flutter Mobile App
│   ├── lib/
│   │   ├── main.dart               # Entry point app
│   │   ├── models/
│   │   │   └── models.dart         # Data models
│   │   ├── providers/              # State management
│   │   │   ├── auth_provider.dart  # Authentication state
│   │   │   └── report_provider.dart # Report state
│   │   ├── screens/                # UI Screens
│   │   │   ├── welcome_screen.dart # Welcome/role selection
│   │   │   ├── auth/               # Authentication screens
│   │   │   │   ├── login_screen.dart
│   │   │   │   ├── login_admin_screen.dart
│   │   │   │   ├── login_officer_screen.dart
│   │   │   │   └── register_screen.dart
│   │   │   ├── citizen/            # Citizen screens
│   │   │   │   ├── home_screen.dart
│   │   │   │   └── edit_profile_screen.dart
│   │   │   ├── officer/            # Officer screens
│   │   │   │   └── officer_home_screen.dart
│   │   │   ├── admin/              # Admin screens
│   │   │   │   └── admin_home_screen.dart
│   │   │   ├── report/             # Report screens
│   │   │   │   ├── create_report_screen.dart
│   │   │   │   └── report_list_screen.dart
│   │   │   └── education/          # Education screens
│   │   │       └── education_screen.dart
│   │   ├── services/               # API services
│   │   └── utils/                  # Utilities
│   ├── android/                    # Android specific
│   ├── ios/                        # iOS specific
│   ├── web/                        # Web specific
│   ├── pubspec.yaml               # Flutter dependencies
│   └── README.md                  # Mobile specific docs
│
├── docker-compose.yml             # Docker Compose configuration
├── QUICK_START_GUIDE.md           # Quick start guide
├── RUNNING_STATUS.md              # Current running status
├── TEST_REPORT.md                 # Test results
└── README.md                      # This file
```

---

## 🧪 Testing

### Backend Testing

#### Manual Testing dengan cURL

**Test Health Check:**
```bash
curl http://localhost:8080/ping
```

**Test Register:**
```bash
curl -X POST http://localhost:8080/api/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test User",
    "email": "test@example.com",
    "password": "test123",
    "phone": "08123456789"
  }'
```

**Test Login:**
```bash
curl -X POST http://localhost:8080/api/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "admin@jaga.id",
    "password": "admin123"
  }'
```

**Test Get Reports (dengan token):**
```bash
curl -X GET http://localhost:8080/api/reports \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

**Test Create Report:**
```bash
curl -X POST http://localhost:8080/api/reports \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Test Report",
    "description": "This is a test report",
    "category": "Sampah",
    "location": "Test Location",
    "latitude": -6.2088,
    "longitude": 106.8456
  }'
```

### Mobile Testing

#### Unit Testing
```bash
cd mobile
flutter test
```

#### Widget Testing
```bash
cd mobile
flutter test test/widget_test.dart
```

#### Integration Testing
```bash
cd mobile
flutter drive --target=test_driver/app.dart
```

### Test Coverage

Lihat hasil testing lengkap di [TEST_REPORT.md](TEST_REPORT.md)

---

## 🔧 Troubleshooting

### Backend Issues

#### Backend tidak bisa start - Port 8080 sudah digunakan
**Error:** `bind: address already in use`

**Solusi:**
```bash
# macOS/Linux - Cek process yang menggunakan port 8080
lsof -ti:8080

# Kill process di port 8080
lsof -ti:8080 | xargs kill -9

# Windows
netstat -ano | findstr :8080
taskkill /PID <PID> /F
```

#### Backend tidak bisa connect ke database
**Error:** `Failed to connect to database` atau `connection refused`

**Solusi:**
1. **Pastikan PostgreSQL berjalan di port 5433:**
   ```bash
   lsof -Pi :5433 -sTCP:LISTEN
   ```

2. **Jika PostgreSQL tidak berjalan:**
   ```bash
   # Menggunakan Postgres.app (macOS)
   # Buka Postgres.app dan start server
   
   # Menggunakan Homebrew (macOS)
   brew services start postgresql@14
   
   # Linux
   sudo systemctl start postgresql
   ```

3. **Verifikasi database exists:**
   ```bash
   psql -h localhost -p 5433 -U postgres -l | grep jaga_lingkungan_db
   ```

4. **Jika database tidak ada, buat manual:**
   ```bash
   psql -h localhost -p 5433 -U postgres -c "CREATE DATABASE jaga_lingkungan_db;"
   ```

#### Script start-backend.sh tidak bisa dijalankan
**Error:** `Permission denied`

**Solusi:**
```bash
# Berikan permission execute
chmod +x start-backend.sh

# Jalankan ulang
./start-backend.sh
```

#### Database connection error
**Error:** `Failed to connect to database`

**Solusi:**
1. Pastikan PostgreSQL berjalan:
   ```bash
   # Cek status PostgreSQL
   # macOS (jika install via Homebrew)
   brew services list
   
   # Linux
   sudo systemctl status postgresql
   
   # Docker
   docker ps | grep postgres
   ```

2. Verifikasi kredensial database di environment variables atau `.env`

3. Test koneksi ke PostgreSQL:
   ```bash
   psql -h localhost -U postgres -d jaga_lingkungan
   ```

4. Jika menggunakan Docker, restart container:
   ```bash
   docker-compose restart postgres
   ```

#### PostgreSQL tidak berjalan
**Error:** `connection refused`

**Solusi:**
```bash
# Menggunakan Docker
docker-compose up -d postgres

# macOS (Homebrew)
brew services start postgresql

# Linux
sudo systemctl start postgresql

# Windows
# Start PostgreSQL service dari Services
```

#### Go module error
**Error:** `cannot find module`

**Solusi:**
```bash
cd backend
go mod tidy
go mod download
```

### Mobile Issues

#### Flutter doctor issues
**Error:** Flutter doctor menunjukkan error

**Solusi:**
```bash
flutter doctor -v
# Ikuti instruksi untuk fix setiap issue
```

#### Build error
**Error:** Build gagal

**Solusi:**
```bash
cd mobile
flutter clean
flutter pub get
flutter run
```

#### Connection refused
**Error:** `Connection refused` atau `Failed to connect to backend`

**Solusi:**
1. Pastikan backend berjalan di port 8080
2. Cek `baseUrl` di `lib/providers/auth_provider.dart`
3. Untuk Android Emulator, gunakan `http://10.0.2.2:8080/api`
4. Untuk Physical Device, gunakan IP lokal komputer

#### No devices found
**Error:** `No devices found`

**Solusi:**
```bash
# Cek devices tersedia
flutter devices

# Untuk iOS - Buka Simulator app terlebih dahulu
open -a Simulator

# Untuk Android - Start emulator dari Android Studio
```

#### Hot reload tidak bekerja
**Solusi:**
1. Tekan `R` untuk hot restart
2. Atau stop dan jalankan ulang `flutter run`

### Database Issues

#### Database locked
**Error:** `database is locked`

**Solusi:**
1. Stop semua instance backend yang berjalan
2. Restart backend

#### Data tidak muncul
**Solusi:**
1. Cek apakah backend berjalan
2. Cek logs di terminal backend
3. Verifikasi token JWT masih valid (expire 24 jam)

### Network Issues

#### CORS error
**Error:** CORS policy error di browser

**Solusi:**
- Backend sudah dikonfigurasi dengan CORS untuk semua origin
- Jika masih error, restart backend

#### Timeout
**Error:** Request timeout

**Solusi:**
1. Cek koneksi internet
2. Pastikan backend berjalan
3. Cek firewall tidak memblok port 8080

---

## 🚀 Deployment

### Backend Deployment

#### Persiapan Production

1. **Ubah Secret Key**
   ```go
   // Gunakan environment variable
   var secretKey = []byte(os.Getenv("JWT_SECRET"))
   ```

2. **Konfigurasi CORS**
   ```go
   // Batasi origin untuk production
   c.Writer.Header().Set("Access-Control-Allow-Origin", "https://yourdomain.com")
   ```

3. **Konfigurasi Database Production**
   - Set environment variables untuk production
   - Gunakan SSL mode: `require` atau `verify-full`
   - Gunakan connection pooling

4. **Build Binary**
   ```bash
   cd backend
   go build -o jaga-lingkungan cmd/api/main.go
   ```

#### Deploy ke Server

**Menggunakan systemd (Linux):**

1. Create service file `/etc/systemd/system/jaga-lingkungan.service`:
   ```ini
   [Unit]
   Description=Jaga Lingkungan API
   After=network.target

   [Service]
   Type=simple
   User=www-data
   WorkingDirectory=/opt/jaga-lingkungan
   ExecStart=/opt/jaga-lingkungan/jaga-lingkungan
   Restart=on-failure

   [Install]
   WantedBy=multi-user.target
   ```

2. Enable dan start service:
   ```bash
   sudo systemctl enable jaga-lingkungan
   sudo systemctl start jaga-lingkungan
   ```

**Menggunakan Docker:**

1. Create `Dockerfile`:
   ```dockerfile
   FROM golang:1.21-alpine
   WORKDIR /app
   COPY . .
   RUN go build -o main cmd/api/main.go
   EXPOSE 8080
   CMD ["./main"]
   ```

2. Build dan run:
   ```bash
   docker build -t jaga-lingkungan-backend .
   docker run -p 8080:8080 jaga-lingkungan-backend
   ```

### Mobile Deployment

#### Build untuk Production

**Android (APK):**
```bash
cd mobile
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

**Android (App Bundle untuk Play Store):**
```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

**iOS (IPA untuk App Store):**
```bash
flutter build ios --release
# Buka Xcode untuk archive dan upload ke App Store
```

**Web:**
```bash
flutter build web --release
# Output: build/web/
```

#### Konfigurasi Production

1. **Update API Base URL**
   
   Edit `lib/providers/auth_provider.dart`:
   ```dart
   final String baseUrl = "https://api.yourdomain.com/api";
   ```

2. **Update App Icons**
   - Android: `android/app/src/main/res/`
   - iOS: `ios/Runner/Assets.xcassets/AppIcon.appiconset/`

3. **Update App Name**
   - Android: `android/app/src/main/AndroidManifest.xml`
   - iOS: `ios/Runner/Info.plist`

4. **Setup Signing**
   - Android: Configure keystore di `android/app/build.gradle`
   - iOS: Configure signing di Xcode

#### Deploy ke Store

**Google Play Store:**
1. Buat akun Google Play Developer
2. Upload app bundle (`.aab`)
3. Isi informasi app (deskripsi, screenshot, dll)
4. Submit untuk review

**Apple App Store:**
1. Buat akun Apple Developer
2. Archive app di Xcode
3. Upload ke App Store Connect
4. Isi informasi app
5. Submit untuk review

---

## 🤝 Kontribusi

Kami menerima kontribusi dari siapa saja! Berikut cara berkontribusi:

### Langkah-langkah Kontribusi

1. **Fork repository ini**
2. **Clone fork Anda**
   ```bash
   git clone https://github.com/your-username/App_JagaLingkungan.git
   ```
3. **Buat branch baru**
   ```bash
   git checkout -b feature/nama-fitur
   ```
4. **Lakukan perubahan**
5. **Commit perubahan**
   ```bash
   git add .
   git commit -m "Add: deskripsi perubahan"
   ```
6. **Push ke branch**
   ```bash
   git push origin feature/nama-fitur
   ```
7. **Buat Pull Request**

### Guidelines

- Ikuti coding style yang ada
- Tulis commit message yang jelas
- Tambahkan dokumentasi untuk fitur baru
- Test code sebelum submit PR
- Update README jika diperlukan

### Code Style

**Go (Backend):**
- Gunakan `gofmt` untuk formatting
- Ikuti [Effective Go](https://golang.org/doc/effective_go)
- Gunakan meaningful variable names

**Dart/Flutter (Mobile):**
- Gunakan `dart format` untuk formatting
- Ikuti [Effective Dart](https://dart.dev/guides/language/effective-dart)
- Gunakan meaningful widget names

### Reporting Bugs

Jika menemukan bug, silakan buat issue dengan informasi:
- Deskripsi bug
- Langkah untuk reproduce
- Expected behavior
- Actual behavior
- Screenshots (jika ada)
- Environment (OS, Flutter version, dll)

### Feature Requests

Untuk request fitur baru, buat issue dengan:
- Deskripsi fitur
- Use case
- Mockup/wireframe (jika ada)
- Priority level

---

## 📚 Dokumentasi Tambahan

- [Quick Start Guide](QUICK_START_GUIDE.md) - Panduan cepat untuk memulai
- [Migration Guide](MIGRATION_GUIDE.md) - Panduan migrasi SQLite ke PostgreSQL
- [Running Status](RUNNING_STATUS.md) - Status aplikasi yang sedang berjalan
- [Test Report](TEST_REPORT.md) - Hasil testing lengkap
- [Mobile README](mobile/README.md) - Dokumentasi khusus mobile app

---

## 🔐 Security

### Best Practices

1. **Jangan commit sensitive data**
   - Secret keys
   - API keys
   - Database credentials
   - User passwords

2. **Gunakan environment variables**
   ```bash
   export JWT_SECRET="your-secret-key"
   export DB_PASSWORD="your-db-password"
   ```

3. **Update dependencies secara berkala**
   ```bash
   # Backend
   go get -u ./...
   
   # Mobile
   flutter pub upgrade
   ```

4. **Implementasi rate limiting** untuk production

5. **Gunakan HTTPS** untuk production

### Melaporkan Security Issues

Jika menemukan security vulnerability, jangan buat public issue. Hubungi kami secara private di:
- Email: security@jagalingkungan.id

---

## 📊 Roadmap

### Version 1.0 (Current) ✅
- [x] User authentication (Citizen, Officer, Admin)
- [x] Report creation with photo and location
- [x] Report status tracking
- [x] Education content
- [x] Admin dashboard
- [x] Profile management

### Version 1.1 (Planned) 🚧
- [ ] Push notifications
- [ ] Report comments/discussion
- [ ] Report voting system
- [ ] Advanced search and filters
- [ ] Export reports to PDF
- [ ] Multi-language support

### Version 2.0 (Future) 🔮
- [ ] Real-time chat with officers
- [ ] Gamification (points, badges)
- [ ] Community leaderboard
- [ ] Integration with government systems
- [ ] AI-powered report categorization
- [ ] Offline mode support

---

## 📈 Statistics

### Project Stats
- **Backend**: Go with Gin Framework
- **Mobile**: Flutter (iOS, Android, Web)
- **Database**: PostgreSQL
- **Authentication**: JWT
- **State Management**: Provider

### Features Count
- **Total Screens**: 12+
- **API Endpoints**: 10+
- **User Roles**: 3 (Citizen, Officer, Admin)
- **Report Categories**: 5+

---

## 🎓 Learning Resources

### Go & Backend
- [Go Documentation](https://go.dev/doc/)
- [Gin Framework](https://gin-gonic.com/docs/)
- [GORM Documentation](https://gorm.io/docs/)

### Flutter & Mobile
- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Provider Package](https://pub.dev/packages/provider)

### Best Practices
- [Clean Code](https://github.com/ryanmcdermott/clean-code-javascript)
- [REST API Design](https://restfulapi.net/)
- [Mobile App Design](https://material.io/design)

---

## 🙏 Acknowledgments

Terima kasih kepada:
- Tim pengembang yang telah berkontribusi
- Community Flutter Indonesia
- Community Go Indonesia
- Semua pengguna yang memberikan feedback

---

## 📞 Kontak & Support

### Tim Pengembang
- **Email**: dev@jagalingkungan.id
- **Website**: https://jagalingkungan.id
- **GitHub**: https://github.com/jagalingkungan

### Community
- **Discord**: [Join our Discord](https://discord.gg/jagalingkungan)
- **Telegram**: [@jagalingkungan](https://t.me/jagalingkungan)
- **Twitter**: [@jagalingkungan](https://twitter.com/jagalingkungan)

### Support
Jika Anda memerlukan bantuan:
1. Cek [Troubleshooting](#-troubleshooting) section
2. Baca [dokumentasi tambahan](#-dokumentasi-tambahan)
3. Buat issue di GitHub
4. Hubungi kami via email

---

## 📄 Lisensi

Proyek ini dilisensikan di bawah [MIT License](LICENSE).

```
MIT License

Copyright (c) 2025 Jaga Lingkungan

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## 🌟 Star History

Jika proyek ini bermanfaat, berikan ⭐ di GitHub!

---

## 📝 Changelog

### Version 1.0.0 (2025-12-08)
- ✨ Initial release
- ✅ User authentication system
- ✅ Report management
- ✅ Education content
- ✅ Admin dashboard
- ✅ Mobile app (iOS, Android, Web)
- ✅ Backend API with Go
- ✅ SQLite database
- ✅ JWT authentication
- ✅ Image upload
- ✅ GPS location support

---

<div align="center">

**Dibuat dengan ❤️ untuk lingkungan yang lebih baik**

[⬆ Kembali ke atas](#-jaga-lingkungan---aplikasi-pelaporan-lingkungan)

</div>
