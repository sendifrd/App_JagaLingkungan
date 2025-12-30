package main

import (
	"app_jaga_lingkungan_backend/internal/config"
	"app_jaga_lingkungan_backend/internal/database"
	"app_jaga_lingkungan_backend/internal/models"
	"encoding/json"
	"fmt"
	"log"
	"os"

	"gorm.io/gorm"
)

func main() {
	// Load configuration
	cfg := config.Load()

	// Connect to database
	db, err := database.Connect(cfg)
	if err != nil {
		log.Fatal("Failed to connect to database:", err)
	}

	fmt.Println("===========================================")
	fmt.Println("   DATABASE VIEWER - JAGA LINGKUNGAN")
	fmt.Println("===========================================")
	fmt.Println()

	// Check command line arguments
	if len(os.Args) > 1 {
		switch os.Args[1] {
		case "users":
			viewUsers(db)
		case "reports":
			viewReports(db)
		case "educations":
			viewEducations(db)
		case "stats":
			viewStatistics(db)
		case "json":
			exportJSON(db)
		default:
			printUsage()
		}
	} else {
		// Default: show all data
		viewUsers(db)
		fmt.Println()
		viewReports(db)
		fmt.Println()
		viewStatistics(db)
	}
}

func printUsage() {
	fmt.Println("Usage: go run scripts/view_data.go [command]")
	fmt.Println()
	fmt.Println("Commands:")
	fmt.Println("  users       - View all users")
	fmt.Println("  reports     - View all reports")
	fmt.Println("  educations  - View all educations")
	fmt.Println("  stats       - View statistics")
	fmt.Println("  json        - Export all data to JSON")
	fmt.Println()
	fmt.Println("Example:")
	fmt.Println("  go run scripts/view_data.go users")
	fmt.Println("  go run scripts/view_data.go reports")
}

func viewUsers(db *gorm.DB) {
	var users []models.User
	if err := db.Find(&users).Error; err != nil {
		log.Println("Error fetching users:", err)
		return
	}

	fmt.Println("=== USERS ===")
	fmt.Printf("Total: %d users\n\n", len(users))

	if len(users) == 0 {
		fmt.Println("No users found.")
		return
	}

	fmt.Printf("%-5s %-20s %-25s %-10s %-15s\n", "ID", "Name", "Email", "Role", "Phone")
	fmt.Println("--------------------------------------------------------------------------------")

	for _, u := range users {
		fmt.Printf("%-5d %-20s %-25s %-10s %-15s\n",
			u.ID,
			truncate(u.Name, 20),
			truncate(u.Email, 25),
			u.Role,
			u.Phone,
		)
	}
}

func viewReports(db *gorm.DB) {
	var reports []models.Report
	if err := db.Preload("User").Order("created_at DESC").Limit(20).Find(&reports).Error; err != nil {
		log.Println("Error fetching reports:", err)
		return
	}

	fmt.Println("=== REPORTS (Latest 20) ===")
	fmt.Printf("Total: %d reports\n\n", len(reports))

	if len(reports) == 0 {
		fmt.Println("No reports found.")
		return
	}

	fmt.Printf("%-5s %-30s %-12s %-12s %-20s\n", "ID", "Title", "Status", "Category", "Reporter")
	fmt.Println("--------------------------------------------------------------------------------")

	for _, r := range reports {
		reporterName := "Unknown"
		if r.User.Name != "" {
			reporterName = r.User.Name
		}

		fmt.Printf("%-5d %-30s %-12s %-12s %-20s\n",
			r.ID,
			truncate(r.Title, 30),
			r.Status,
			r.Category,
			truncate(reporterName, 20),
		)
	}
}

func viewEducations(db *gorm.DB) {
	var educations []models.Education
	if err := db.Order("created_at DESC").Find(&educations).Error; err != nil {
		log.Println("Error fetching educations:", err)
		return
	}

	fmt.Println("=== EDUCATIONS ===")
	fmt.Printf("Total: %d educations\n\n", len(educations))

	if len(educations) == 0 {
		fmt.Println("No educations found.")
		return
	}

	fmt.Printf("%-5s %-40s %-15s\n", "ID", "Title", "Category")
	fmt.Println("--------------------------------------------------------------------------------")

	for _, e := range educations {
		fmt.Printf("%-5d %-40s %-15s\n",
			e.ID,
			truncate(e.Title, 40),
			e.Category,
		)
	}
}

func viewStatistics(db *gorm.DB) {
	fmt.Println("=== STATISTICS ===")
	fmt.Println()

	// Users by role
	type RoleCount struct {
		Role  string
		Count int64
	}
	var roleCounts []RoleCount
	db.Model(&models.User{}).Select("role, COUNT(*) as count").Group("role").Scan(&roleCounts)

	fmt.Println("Users by Role:")
	for _, rc := range roleCounts {
		fmt.Printf("  %s: %d\n", rc.Role, rc.Count)
	}
	fmt.Println()

	// Reports by status
	type StatusCount struct {
		Status string
		Count  int64
	}
	var statusCounts []StatusCount
	db.Model(&models.Report{}).Select("status, COUNT(*) as count").Group("status").Scan(&statusCounts)

	fmt.Println("Reports by Status:")
	for _, sc := range statusCounts {
		fmt.Printf("  %s: %d\n", sc.Status, sc.Count)
	}
	fmt.Println()

	// Reports by category
	type CategoryCount struct {
		Category string
		Count    int64
	}
	var categoryCounts []CategoryCount
	db.Model(&models.Report{}).Select("category, COUNT(*) as count").Group("category").Scan(&categoryCounts)

	fmt.Println("Reports by Category:")
	for _, cc := range categoryCounts {
		fmt.Printf("  %s: %d\n", cc.Category, cc.Count)
	}
	fmt.Println()

	// Total counts
	var totalUsers, totalReports, totalEducations int64
	db.Model(&models.User{}).Count(&totalUsers)
	db.Model(&models.Report{}).Count(&totalReports)
	db.Model(&models.Education{}).Count(&totalEducations)

	fmt.Println("Total Counts:")
	fmt.Printf("  Users: %d\n", totalUsers)
	fmt.Printf("  Reports: %d\n", totalReports)
	fmt.Printf("  Educations: %d\n", totalEducations)
}

func exportJSON(db *gorm.DB) {
	fmt.Println("=== EXPORTING TO JSON ===")
	fmt.Println()

	// Export users
	var users []models.User
	db.Find(&users)
	usersJSON, _ := json.MarshalIndent(users, "", "  ")
	if err := os.WriteFile("users_export.json", usersJSON, 0644); err != nil {
		log.Println("Error writing users JSON:", err)
	} else {
		fmt.Println("✓ Users exported to: users_export.json")
	}

	// Export reports
	var reports []models.Report
	db.Preload("User").Find(&reports)
	reportsJSON, _ := json.MarshalIndent(reports, "", "  ")
	if err := os.WriteFile("reports_export.json", reportsJSON, 0644); err != nil {
		log.Println("Error writing reports JSON:", err)
	} else {
		fmt.Println("✓ Reports exported to: reports_export.json")
	}

	// Export educations
	var educations []models.Education
	db.Find(&educations)
	educationsJSON, _ := json.MarshalIndent(educations, "", "  ")
	if err := os.WriteFile("educations_export.json", educationsJSON, 0644); err != nil {
		log.Println("Error writing educations JSON:", err)
	} else {
		fmt.Println("✓ Educations exported to: educations_export.json")
	}

	fmt.Println()
	fmt.Println("Export completed!")
}

func truncate(s string, maxLen int) string {
	if len(s) <= maxLen {
		return s
	}
	return s[:maxLen-3] + "..."
}
