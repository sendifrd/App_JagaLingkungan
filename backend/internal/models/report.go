package models

import "gorm.io/gorm"

type ReportStatus string

const (
	StatusPending   ReportStatus = "Pending"  // Menunggu approval admin
	StatusApproved  ReportStatus = "Approved" // Disetujui admin, siap dikerjakan petugas
	StatusInProcess ReportStatus = "Diproses" // Sedang dikerjakan petugas
	StatusDone      ReportStatus = "Selesai"  // Selesai dikerjakan
	StatusRejected  ReportStatus = "Ditolak"  // Ditolak oleh admin
)

type Report struct {
	gorm.Model
	UserID          uint         `json:"user_id"`
	User            User         `json:"user" gorm:"foreignKey:UserID"`
	OfficerID       *uint        `json:"officer_id"` // Nullable if not assigned
	Officer         *User        `json:"officer" gorm:"foreignKey:OfficerID"`
	Title           string       `json:"title"`
	Description     string       `json:"description"`
	LocationAddress string       `json:"location_address"`
	Latitude        float64      `json:"latitude"`
	Longitude       float64      `json:"longitude"`
	Category        string       `json:"category"` // Sampah, Banjir, etc.
	ImageURL        string       `json:"image_url"`
	Status          ReportStatus `json:"status" gorm:"default:'Pending'"`
	Progress        int          `json:"progress" gorm:"default:0"` // Progress percentage 0-100
	Feedback        string       `json:"feedback"`                  // Notes from officer/admin
	EvidenceImage   string       `json:"evidence_image"`            // Proof of completion
}
