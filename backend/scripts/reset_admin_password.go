package main

import (
	"fmt"
	"log"

	"golang.org/x/crypto/bcrypt"
	"gorm.io/driver/postgres"
	"gorm.io/gorm"
)

type User struct {
	ID       uint   `gorm:"primaryKey"`
	Email    string `gorm:"uniqueIndex"`
	Password string
}

func main() {
	// Database connection
	dsn := "host=localhost user=postgres password=postgres dbname=jaga_lingkungan_db port=5433 sslmode=disable"
	db, err := gorm.Open(postgres.Open(dsn), &gorm.Config{})
	if err != nil {
		log.Fatal("Failed to connect to database:", err)
	}

	// Hash password "admin123"
	password := "admin123"
	hashedPassword, err := bcrypt.GenerateFromPassword([]byte(password), 14)
	if err != nil {
		log.Fatal("Failed to hash password:", err)
	}

	// Update admin password
	result := db.Model(&User{}).Where("email = ?", "admin@jaga.id").Update("password", string(hashedPassword))
	if result.Error != nil {
		log.Fatal("Failed to update password:", result.Error)
	}

	if result.RowsAffected == 0 {
		log.Fatal("No user found with email admin@jaga.id")
	}

	fmt.Println("✅ Admin password has been reset successfully!")
	fmt.Println("Email: admin@jaga.id")
	fmt.Println("Password: admin123")
	fmt.Printf("New hash: %s\n", string(hashedPassword))
}
