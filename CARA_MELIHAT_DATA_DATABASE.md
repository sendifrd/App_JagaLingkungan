# Cara Melihat Data di Database PostgreSQL

## Informasi Database
- **Database Name**: jaga_lingkungan
- **User**: postgres
- **Password**: postgres
- **Port**: 5434 (external), 5432 (internal container)
- **Host**: localhost (dari luar container) atau postgres (dari dalam container)

## Tabel yang Ada
1. **users** - Data pengguna (admin, petugas, warga)
2. **reports** - Data laporan lingkungan
3. **educations** - Data edukasi lingkungan

---

## Metode 1: Menggunakan psql (Command Line)

### A. Jika Database Berjalan di Docker

```bash
# Masuk ke container PostgreSQL
docker exec -it jaga_lingkungan_db psql -U postgres -d jaga_lingkungan

# Atau langsung dari host (tanpa masuk container)
psql -h localhost -p 5434 -U postgres -d jaga_lingkungan
```

### B. Perintah SQL untuk Melihat Data

```sql
-- Melihat semua tabel
\dt

-- Melihat struktur tabel users
\d users

-- Melihat struktur tabel reports
\d reports

-- Melihat struktur tabel educations
\d educations

-- Melihat semua data users
SELECT * FROM users;

-- Melihat users berdasarkan role
SELECT id, name, email, role, phone, created_at FROM users WHERE role = 'admin';
SELECT id, name, email, role, phone, created_at FROM users WHERE role = 'officer';
SELECT id, name, email, role, phone, created_at FROM users WHERE role = 'citizen';

-- Melihat semua laporan
SELECT * FROM reports;

-- Melihat laporan dengan informasi user
SELECT r.id, r.title, r.description, r.status, r.category, 
       u.name as reporter_name, u.email as reporter_email,
       r.created_at
FROM reports r
LEFT JOIN users u ON r.user_id = u.id
ORDER BY r.created_at DESC;

-- Melihat laporan berdasarkan status
SELECT id, title, status, category, created_at FROM reports WHERE status = 'pending';
SELECT id, title, status, category, created_at FROM reports WHERE status = 'approved';
SELECT id, title, status, category, created_at FROM reports WHERE status = 'in_progress';
SELECT id, title, status, category, created_at FROM reports WHERE status = 'completed';
SELECT id, title, status, category, created_at FROM reports WHERE status = 'rejected';

-- Melihat statistik laporan
SELECT status, COUNT(*) as total FROM reports GROUP BY status;
SELECT category, COUNT(*) as total FROM reports GROUP BY category;

-- Melihat semua data edukasi
SELECT * FROM educations;

-- Keluar dari psql
\q
```

---

## Metode 2: Menggunakan pgAdmin (GUI)

### Instalasi pgAdmin
```bash
# macOS
brew install --cask pgadmin4

# Atau download dari: https://www.pgadmin.org/download/
```

### Koneksi ke Database
1. Buka pgAdmin
2. Klik kanan pada "Servers" → "Register" → "Server"
3. Isi detail koneksi:
   - **Name**: Jaga Lingkungan
   - **Host**: localhost
   - **Port**: 5434
   - **Database**: jaga_lingkungan
   - **Username**: postgres
   - **Password**: postgres
4. Klik "Save"

### Melihat Data
1. Expand: Servers → Jaga Lingkungan → Databases → jaga_lingkungan → Schemas → public → Tables
2. Klik kanan pada tabel (users/reports/educations) → "View/Edit Data" → "All Rows"

---

## Metode 3: Menggunakan DBeaver (GUI - Recommended)

### Instalasi DBeaver
```bash
# macOS
brew install --cask dbeaver-community

# Atau download dari: https://dbeaver.io/download/
```

### Koneksi ke Database
1. Buka DBeaver
2. Klik "New Database Connection" (icon plug)
3. Pilih "PostgreSQL"
4. Isi detail:
   - **Host**: localhost
   - **Port**: 5434
   - **Database**: jaga_lingkungan
   - **Username**: postgres
   - **Password**: postgres
5. Test Connection → Finish

### Melihat Data
1. Expand: jaga_lingkungan → Schemas → public → Tables
2. Double-click pada tabel untuk melihat data
3. Atau klik kanan → "View Data"

---

## Metode 4: Menggunakan TablePlus (GUI - macOS)

### Instalasi TablePlus
```bash
# macOS
brew install --cask tableplus

# Atau download dari: https://tableplus.com/
```

### Koneksi ke Database
1. Buka TablePlus
2. Klik "Create a new connection"
3. Pilih "PostgreSQL"
4. Isi detail:
   - **Name**: Jaga Lingkungan
   - **Host**: localhost
   - **Port**: 5434
   - **User**: postgres
   - **Password**: postgres
   - **Database**: jaga_lingkungan
5. Test → Connect

---

## Metode 5: Menggunakan Script Shell

### Script untuk Melihat Data Users

```bash
#!/bin/bash
# Simpan sebagai view_users.sh

echo "=== DATA USERS ==="
docker exec -it jaga_lingkungan_db psql -U postgres -d jaga_lingkungan -c "SELECT id, name, email, role, phone, created_at FROM users ORDER BY created_at DESC;"
```

### Script untuk Melihat Data Reports

```bash
#!/bin/bash
# Simpan sebagai view_reports.sh

echo "=== DATA REPORTS ==="
docker exec -it jaga_lingkungan_db psql -U postgres -d jaga_lingkungan -c "SELECT r.id, r.title, r.status, r.category, u.name as reporter, r.created_at FROM reports r LEFT JOIN users u ON r.user_id = u.id ORDER BY r.created_at DESC;"
```

### Cara Menggunakan Script

```bash
# Beri permission execute
chmod +x view_users.sh
chmod +x view_reports.sh

# Jalankan
./view_users.sh
./view_reports.sh
```

---

## Metode 6: Membuat Script Go untuk View Data

### Script Go untuk Export Data

```go
// Simpan sebagai backend/scripts/view_data.go
package main

import (
	"app_jaga_lingkungan_backend/internal/config"
	"app_jaga_lingkungan_backend/internal/database"
	"app_jaga_lingkungan_backend/internal/models"
	"encoding/json"
	"fmt"
	"log"
)

func main() {
	cfg := config.Load()
	db, err := database.Connect(cfg)
	if err != nil {
		log.Fatal(err)
	}

	// View Users
	var users []models.User
	db.Find(&users)
	fmt.Println("\n=== USERS ===")
	for _, u := range users {
		fmt.Printf("ID: %d | Name: %s | Email: %s | Role: %s\n", 
			u.ID, u.Name, u.Email, u.Role)
	}

	// View Reports
	var reports []models.Report
	db.Preload("User").Find(&reports)
	fmt.Println("\n=== REPORTS ===")
	for _, r := range reports {
		fmt.Printf("ID: %d | Title: %s | Status: %s | Reporter: %s\n", 
			r.ID, r.Title, r.Status, r.User.Name)
	}

	// Export to JSON
	usersJSON, _ := json.MarshalIndent(users, "", "  ")
	reportsJSON, _ := json.MarshalIndent(reports, "", "  ")
	
	fmt.Println("\n=== USERS JSON ===")
	fmt.Println(string(usersJSON))
	
	fmt.Println("\n=== REPORTS JSON ===")
	fmt.Println(string(reportsJSON))
}
```

### Cara Menjalankan Script Go

```bash
cd backend
go run scripts/view_data.go
```

---

## Query SQL Berguna

### Statistik Database

```sql
-- Total users per role
SELECT role, COUNT(*) as total 
FROM users 
GROUP BY role;

-- Total reports per status
SELECT status, COUNT(*) as total 
FROM reports 
GROUP BY status;

-- Total reports per category
SELECT category, COUNT(*) as total 
FROM reports 
GROUP BY category;

-- Reports created today
SELECT COUNT(*) as total_today 
FROM reports 
WHERE DATE(created_at) = CURRENT_DATE;

-- Reports created this week
SELECT COUNT(*) as total_this_week 
FROM reports 
WHERE created_at >= DATE_TRUNC('week', CURRENT_DATE);

-- Reports created this month
SELECT COUNT(*) as total_this_month 
FROM reports 
WHERE created_at >= DATE_TRUNC('month', CURRENT_DATE);

-- Most active reporters
SELECT u.name, u.email, COUNT(r.id) as total_reports
FROM users u
LEFT JOIN reports r ON u.id = r.user_id
GROUP BY u.id, u.name, u.email
ORDER BY total_reports DESC
LIMIT 10;

-- Reports with location
SELECT id, title, latitude, longitude, address
FROM reports
WHERE latitude IS NOT NULL AND longitude IS NOT NULL;
```

### Backup Database

```bash
# Backup database
docker exec jaga_lingkungan_db pg_dump -U postgres jaga_lingkungan > backup_$(date +%Y%m%d_%H%M%S).sql

# Restore database
docker exec -i jaga_lingkungan_db psql -U postgres jaga_lingkungan < backup_20240101_120000.sql
```

---

## Troubleshooting

### Database tidak bisa diakses
```bash
# Cek apakah container berjalan
docker ps | grep jaga_lingkungan_db

# Jika tidak berjalan, start container
docker-compose up -d postgres

# Cek logs
docker logs jaga_lingkungan_db
```

### Port sudah digunakan
```bash
# Cek port yang digunakan
lsof -i :5434

# Atau gunakan port lain di docker-compose.yml
# Ubah "5434:5432" menjadi "5435:5432"
```

### Connection refused
```bash
# Pastikan database sudah ready
docker exec jaga_lingkungan_db pg_isready -U postgres

# Restart container jika perlu
docker-compose restart postgres
```

---

## Tips

1. **Gunakan GUI Tool** untuk eksplorasi data yang lebih mudah (DBeaver/TablePlus)
2. **Gunakan psql** untuk query cepat dan scripting
3. **Backup database** secara berkala
4. **Jangan expose password** di production
5. **Gunakan read-only user** untuk viewing data di production

---

## Default Users

Setelah database di-migrate, akan ada 2 user default:

1. **Admin**
   - Email: admin@jaga.id
   - Password: admin123
   - Role: admin

2. **Petugas**
   - Email: petugas@jaga.id
   - Password: petugas123
   - Role: officer

---

## Contoh Output

### Melihat Users
```
 id |      name       |      email       |  role   |    phone     |         created_at         
----+-----------------+------------------+---------+--------------+----------------------------
  1 | Admin Jaga      | admin@jaga.id    | admin   | 081234567890 | 2024-01-15 10:30:00
  2 | Petugas Lapangan| petugas@jaga.id  | officer | 081234567891 | 2024-01-15 10:30:01
  3 | John Doe        | john@example.com | citizen | 081234567892 | 2024-01-15 11:00:00
```

### Melihat Reports
```
 id |        title         |   status    | category |  reporter_name   |         created_at         
----+----------------------+-------------+----------+------------------+----------------------------
  1 | Sampah Menumpuk      | approved    | sampah   | John Doe         | 2024-01-15 12:00:00
  2 | Jalan Rusak          | in_progress | jalan    | Jane Smith       | 2024-01-15 13:00:00
  3 | Lampu Jalan Mati     | pending     | lampu    | Bob Johnson      | 2024-01-15 14:00:00
```

---

Selamat mencoba! Jika ada pertanyaan, silakan tanyakan.
