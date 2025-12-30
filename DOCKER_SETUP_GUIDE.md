# Panduan Setup Docker - Jaga Lingkungan

## 🚨 Masalah: Port Conflict

Jika Anda mendapat error seperti ini:
```
Error response from daemon: ports are not available
```

Ini berarti port yang dibutuhkan Docker sudah digunakan oleh aplikasi lain (biasanya PostgreSQL lokal).

## 📋 Solusi yang Tersedia

Kami menyediakan **3 cara** untuk menjalankan aplikasi:

### ✅ Opsi 1: Docker dengan PostgreSQL di Port 5434 (RECOMMENDED)

**Kelebihan:**
- Tidak perlu menghentikan PostgreSQL lokal
- Kedua database bisa berjalan bersamaan
- Paling mudah dan aman

**Cara Menggunakan:**
```bash
# Menggunakan script helper (recommended)
chmod +x start-docker.sh
./start-docker.sh 1

# Atau langsung dengan docker-compose
docker-compose up -d
```

**Akses:**
- Backend API: `http://localhost:8080`
- PostgreSQL Docker: `localhost:5434`
- PostgreSQL Lokal: `localhost:5432` (tetap berjalan)

---

### ✅ Opsi 2: Docker Tanpa PostgreSQL (Gunakan PostgreSQL Lokal)

**Kelebihan:**
- Menggunakan database yang sudah ada
- Tidak perlu setup database baru
- Data tetap tersimpan di PostgreSQL lokal

**Cara Menggunakan:**

1. **Pastikan PostgreSQL lokal berjalan di port 5432**
   ```bash
   # Cek apakah PostgreSQL berjalan
   lsof -i :5432
   ```

2. **Buat database jika belum ada**
   ```bash
   psql -U postgres -c "CREATE DATABASE jaga_lingkungan;"
   ```

3. **Jalankan Docker tanpa PostgreSQL**
   ```bash
   # Menggunakan script helper
   ./start-docker.sh 2
   
   # Atau langsung dengan docker-compose
   docker-compose -f docker-compose-no-db.yml up -d
   ```

**Akses:**
- Backend API: `http://localhost:8080`
- PostgreSQL Lokal: `localhost:5432`

---

### ✅ Opsi 3: Stop PostgreSQL Lokal, Gunakan Docker di Port 5432

**Kelebihan:**
- Menggunakan port default PostgreSQL (5432)
- Semua dalam Docker (lebih konsisten)

**Cara Menggunakan:**

1. **Stop PostgreSQL lokal**
   ```bash
   # Menggunakan script helper
   chmod +x stop-local-postgres.sh
   ./stop-local-postgres.sh
   
   # Atau manual:
   # Untuk PostgreSQL 18 (EnterpriseDB)
   sudo /Library/PostgreSQL/18/bin/pg_ctl stop -D /Library/PostgreSQL/18/data
   
   # Untuk Homebrew
   brew services stop postgresql
   
   # Untuk Postgres.app
   # Hentikan melalui menu bar icon
   ```

2. **Edit docker-compose.yml** - ubah port kembali ke 5432:
   ```yaml
   ports:
     - "5432:5432"  # Ubah dari 5434:5432
   ```

3. **Jalankan Docker**
   ```bash
   docker-compose up -d
   ```

**Akses:**
- Backend API: `http://localhost:8080`
- PostgreSQL Docker: `localhost:5432`

---

## 🛠️ Script Helper

### start-docker.sh

Script interaktif untuk mengelola Docker dengan mudah.

```bash
# Buat executable
chmod +x start-docker.sh

# Jalankan dengan menu interaktif
./start-docker.sh

# Atau langsung dengan parameter
./start-docker.sh 1    # Start dengan Docker PostgreSQL (port 5434)
./start-docker.sh 2    # Start tanpa PostgreSQL (gunakan lokal)
./start-docker.sh 3    # Stop semua container
./start-docker.sh 4    # Stop dan hapus volumes
./start-docker.sh 5    # Lihat status
./start-docker.sh 6    # Lihat logs
```

### stop-local-postgres.sh

Script untuk menghentikan PostgreSQL lokal.

```bash
chmod +x stop-local-postgres.sh
./stop-local-postgres.sh
```

---

## 📊 Cek Status Port

Untuk melihat port mana yang sedang digunakan:

```bash
# Cek port 5432
lsof -i :5432

# Cek port 5434
lsof -i :5434

# Cek port 8080
lsof -i :8080

# Cek semua port PostgreSQL dan backend
netstat -an | grep -E '(5432|5434|8080).*LISTEN'
```

---

## 🔧 Troubleshooting

### Problem: "ports are not available"

**Solusi:**
1. Gunakan Opsi 1 (port 5434) - paling mudah
2. Atau stop PostgreSQL lokal dan gunakan Opsi 3

### Problem: "Cannot connect to database"

**Cek:**
1. Apakah container PostgreSQL berjalan?
   ```bash
   docker ps | grep postgres
   ```

2. Apakah database sudah dibuat?
   ```bash
   # Untuk Docker PostgreSQL
   docker exec -it jaga_lingkungan_db psql -U postgres -c "\l"
   
   # Untuk PostgreSQL lokal
   psql -U postgres -c "\l"
   ```

3. Cek logs container:
   ```bash
   docker logs jaga_lingkungan_db
   docker logs jaga_lingkungan_backend
   ```

### Problem: Backend tidak bisa connect ke PostgreSQL lokal

Jika menggunakan `docker-compose-no-db.yml`:

1. Pastikan PostgreSQL lokal berjalan
2. Pastikan database `jaga_lingkungan` sudah dibuat
3. Cek password PostgreSQL lokal (default: postgres)

---

## 📝 Konfigurasi Database

### Untuk Docker PostgreSQL (port 5434)

```
Host: localhost
Port: 5434
User: postgres
Password: postgres
Database: jaga_lingkungan
```

### Untuk PostgreSQL Lokal (port 5432)

```
Host: localhost
Port: 5432
User: postgres
Password: postgres (atau password Anda)
Database: jaga_lingkungan
```

---

## 🔄 Migrasi Data

Jika Anda ingin memindahkan data dari PostgreSQL lokal ke Docker:

```bash
# 1. Backup dari PostgreSQL lokal
pg_dump -U postgres -h localhost -p 5432 jaga_lingkungan > backup.sql

# 2. Restore ke Docker PostgreSQL
docker exec -i jaga_lingkungan_db psql -U postgres jaga_lingkungan < backup.sql
```

---

## 🚀 Quick Start (Recommended)

Untuk pengguna baru, ikuti langkah ini:

```bash
# 1. Buat script executable
chmod +x start-docker.sh

# 2. Jalankan dengan opsi 1 (paling mudah)
./start-docker.sh 1

# 3. Tunggu hingga selesai, lalu cek status
./start-docker.sh 5

# 4. Akses aplikasi
# Backend: http://localhost:8080
# Database: localhost:5434
```

---

## 📞 Bantuan Lebih Lanjut

Jika masih ada masalah:

1. Cek logs: `./start-docker.sh 6`
2. Cek status: `./start-docker.sh 5`
3. Restart container: `./start-docker.sh 3` kemudian `./start-docker.sh 1`
4. Clean install: `./start-docker.sh 4` kemudian `./start-docker.sh 1`

---

## 📌 Catatan Penting

- **Port 5434** dipilih karena tidak konflik dengan instalasi PostgreSQL standar
- Jika Anda tidak memerlukan PostgreSQL lokal, lebih baik gunakan Opsi 3
- Data di Docker PostgreSQL tersimpan di volume, jadi tidak hilang saat restart
- Gunakan `docker-compose down -v` hanya jika ingin menghapus semua data
