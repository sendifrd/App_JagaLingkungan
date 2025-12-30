package models

import "gorm.io/gorm"

type Education struct {
	gorm.Model
	Title    string `json:"title"`
	Content  string `json:"content"` // Markdown or HTML
	Category string `json:"category"`
	ImageURL string `json:"image_url"`
	Author   string `json:"author"`
}
