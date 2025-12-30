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
			Name:     "Petugas Lapangan",
			Email:    "petugas@jaga.id",
			Password: string(hashedPassword),
			Role:     models.RoleOfficer,
			Phone:    "081234567891",
		}
		if err := db.Create(&officer).Error; err != nil {
			return fmt.Errorf("failed to create officer: %w", err)
		}
		log.Println("Created default officer: petugas@jaga.id / petugas123")
	}

	return nil
}
