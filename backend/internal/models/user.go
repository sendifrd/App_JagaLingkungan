package models

import "gorm.io/gorm"

type Role string

const (
	RoleCitizen string = "citizen"
	RoleOfficer string = "officer"
	RoleAdmin   string = "admin"
)

type User struct {
	gorm.Model
	Name             string `json:"name"`
	Email            string `json:"email" gorm:"unique"`
	Password         string `json:"-"`
	Phone            string `json:"phone"`
	Role             string `json:"role" gorm:"default:'citizen'"` // citizen, officer, admin
	ResetToken       string `json:"-"`                             // Token for password reset
	ResetTokenExpiry *int64 `json:"-"`                             // Unix timestamp for token expiry
}
