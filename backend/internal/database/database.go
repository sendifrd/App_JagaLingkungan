package database

import (
	"app_jaga_lingkungan_backend/internal/config"
	"app_jaga_lingkungan_backend/internal/models"
	"fmt"
	"log"

	"golang.org/x/crypto/bcrypt"
	"gorm.io/driver/postgres"
	"gorm.io/gorm"
)

func Connect(cfg *config.Config) (*gorm.DB, error) {
	dsn := fmt.Sprintf(
		"host=%s port=%s user=%s password=%s dbname=%s sslmode=%s",
		cfg.DBHost, cfg.DBPort, cfg.DBUser, cfg.DBPassword, cfg.DBName, cfg.DBSSLMode,
	)

	db, err := gorm.Open(postgres.Open(dsn), &gorm.Config{})
	if err != nil {
		return nil, fmt.Errorf("failed to connect to database: %w", err)
	}

	log.Println("Successfully connected to PostgreSQL database")
	return db, nil
}

func AutoMigrate(db *gorm.DB) error {
	err := db.AutoMigrate(&models.User{}, &models.Report{}, &models.Education{})
	if err != nil {
		return fmt.Errorf("failed to auto-migrate: %w", err)
	}
	return nil
}

func SeedDefaultUsers(db *gorm.DB) error {
	// Check if admin exists
	var adminCount int64
	db.Model(&models.User{}).Where("email = ?", "admin@jaga.id").Count(&adminCount)
	if adminCount == 0 {
		hashedPassword, _ := bcrypt.GenerateFromPassword([]byte("admin123"), 14)
		admin := models.User{
			Name:     "Admin Jaga",
			Email:    "admin@jaga.id",
			Password: string(hashedPassword),
			Role:     models.RoleAdmin,
			Phone:    "081234567890",
		}
		if err := db.Create(&admin).Error; err != nil {
			return fmt.Errorf("failed to create admin: %w", err)
		}
		log.Println("Created default admin: admin@jaga.id / admin123")
	}

	// Check if officer exists
	var officerCount int64
	db.Model(&models.User{}).Where("email = ?", "petugas@jaga.id").Count(&officerCount)
	if officerCount == 0 {
		hashedPassword, _ := bcrypt.GenerateFromPassword([]byte("petugas123"), 14)
		officer := models.User{
			Name:     "Petugas Kebersihan",
			Email:    "petugas@jaga.id",
			Password: string(hashedPassword),
			Role:     models.RoleOfficer,
			Phone:    "081234560000",
		}
		if err := db.Create(&officer).Error; err != nil {
			return fmt.Errorf("failed to create officer: %w", err)
		}
		log.Println("Created default officer: petugas@jaga.id / petugas123")
	}

	// Check if citizen exists
	var citizenCount int64
	db.Model(&models.User{}).Where("email = ?", "warga@jaga.id").Count(&citizenCount)
	if citizenCount == 0 {
		hashedPassword, _ := bcrypt.GenerateFromPassword([]byte("warga123"), 14)
		citizen := models.User{
			Name:     "Warga Peduli",
			Email:    "warga@jaga.id",
			Password: string(hashedPassword),
			Role:     models.RoleCitizen,
			Phone:    "081234567892",
		}
		if err := db.Create(&citizen).Error; err != nil {
			return fmt.Errorf("failed to create citizen: %w", err)
		}
		log.Println("Created default citizen: warga@jaga.id / warga123")
	}

	return nil
}

func SeedDefaultReports(db *gorm.DB) error {
	// Check if reports already exist
	var reportCount int64
	db.Model(&models.Report{}).Count(&reportCount)
	if reportCount > 0 {
		log.Println("Reports already exist, skipping seed")
		return nil
	}

	// Get warga user for reports
	var warga models.User
	if err := db.Where("email = ?", "warga@jaga.id").First(&warga).Error; err != nil {
		log.Println("Warga user not found, cannot seed reports")
		return nil
	}

	// Get officer for assigned reports
	var officer models.User
	db.Where("email = ?", "petugas@jaga.id").First(&officer)

	// Sample reports in Jakarta area
	reports := []models.Report{
		{
			UserID:          warga.ID,
			Title:           "Sampah Menumpuk di Jalan Sudirman",
			Description:     "Terdapat tumpukan sampah yang sudah beberapa hari tidak diangkut di depan gedung perkantoran Jalan Sudirman.",
			LocationAddress: "Jl. Jenderal Sudirman, Jakarta Pusat",
			Latitude:        -6.2088,
			Longitude:       106.8219,
			Category:        "Sampah",
			Status:          models.StatusPending,
		},
		{
			UserID:          warga.ID,
			Title:           "Jalan Berlubang di Kemang",
			Description:     "Lubang besar di jalan yang membahayakan pengendara motor, sudah ada beberapa kecelakaan.",
			LocationAddress: "Jl. Kemang Raya, Jakarta Selatan",
			Latitude:        -6.2615,
			Longitude:       106.8106,
			Category:        "Jalan Berlubang",
			Status:          models.StatusApproved,
		},
		{
			UserID:          warga.ID,
			OfficerID:       &officer.ID,
			Title:           "Banjir di Kampung Melayu",
			Description:     "Genangan air setinggi 50cm akibat hujan deras tadi malam, warga kesulitan beraktivitas.",
			LocationAddress: "Kampung Melayu, Jakarta Timur",
			Latitude:        -6.2255,
			Longitude:       106.8636,
			Category:        "Banjir",
			Status:          models.StatusInProcess,
			Progress:        50,
			Feedback:        "Tim sedang melakukan penyedotan air",
		},
		{
			UserID:          warga.ID,
			OfficerID:       &officer.ID,
			Title:           "Pohon Tumbang di Menteng",
			Description:     "Pohon besar tumbang menghalangi jalan utama, diperlukan alat berat untuk evakuasi.",
			LocationAddress: "Jl. Diponegoro, Menteng, Jakarta Pusat",
			Latitude:        -6.1944,
			Longitude:       106.8413,
			Category:        "Pohon Tumbang",
			Status:          models.StatusDone,
			Progress:        100,
			Feedback:        "Pohon sudah dievakuasi dan jalan sudah bisa dilalui",
		},
		{
			UserID:          warga.ID,
			Title:           "Polusi Pabrik di Cakung",
			Description:     "Asap hitam dari pabrik yang mencemari udara sekitar pemukiman warga.",
			LocationAddress: "Cakung, Jakarta Timur",
			Latitude:        -6.1850,
			Longitude:       106.9490,
			Category:        "Polusi",
			Status:          models.StatusPending,
		},
		{
			UserID:          warga.ID,
			Title:           "Sampah di Kali Ciliwung",
			Description:     "Banyak sampah plastik mengapung di Kali Ciliwung yang menyebabkan penyumbatan.",
			LocationAddress: "Tebet, Jakarta Selatan",
			Latitude:        -6.2296,
			Longitude:       106.8536,
			Category:        "Sampah",
			Status:          models.StatusApproved,
		},
		{
			UserID:          warga.ID,
			Title:           "Jalan Rusak di Kelapa Gading",
			Description:     "Aspal jalan sudah rusak parah dan berbahaya untuk kendaraan.",
			LocationAddress: "Kelapa Gading, Jakarta Utara",
			Latitude:        -6.1571,
			Longitude:       106.9081,
			Category:        "Jalan Rusak",
			Status:          models.StatusRejected,
			Feedback:        "Sudah masuk jadwal perbaikan Dinas PU bulan depan",
		},
		{
			UserID:          warga.ID,
			OfficerID:       &officer.ID,
			Title:           "Vandalisme di Taman Suropati",
			Description:     "Dinding taman dicoret-coret dengan cat semprot, merusak keindahan taman.",
			LocationAddress: "Taman Suropati, Menteng",
			Latitude:        -6.1986,
			Longitude:       106.8395,
			Category:        "Vandalisme",
			Status:          models.StatusDone,
			Progress:        100,
			Feedback:        "Dinding sudah dibersihkan dan dicat ulang",
		},
	}

	for _, report := range reports {
		if err := db.Create(&report).Error; err != nil {
			log.Printf("Failed to create report: %v", err)
		}
	}

	log.Printf("Created %d sample reports in Jakarta area", len(reports))
	return nil
}
