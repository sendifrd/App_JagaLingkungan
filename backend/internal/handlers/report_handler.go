package handlers

import (
	"app_jaga_lingkungan_backend/internal/models"
	"net/http"

	"github.com/gin-gonic/gin"
	"gorm.io/gorm"
)

type ReportHandler struct {
	DB *gorm.DB
}

func NewReportHandler(db *gorm.DB) *ReportHandler {
	return &ReportHandler{DB: db}
}

func (h *ReportHandler) CreateReport(c *gin.Context) {
	var input models.Report
	if err := c.ShouldBindJSON(&input); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	userIDRaw, _ := c.Get("user_id")
	input.UserID = uint(userIDRaw.(float64))
	input.Status = models.StatusPending

	if err := h.DB.Create(&input).Error; err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	c.JSON(http.StatusOK, input)
}

func (h *ReportHandler) GetReports(c *gin.Context) {
	roleRaw, _ := c.Get("role")
	role := roleRaw.(string)

	var reports []models.Report

	if role == string(models.RoleCitizen) {
		// Warga hanya lihat laporan mereka sendiri
		userIDRaw, _ := c.Get("user_id")
		userID := uint(userIDRaw.(float64))
		h.DB.Preload("User").Where("user_id = ?", userID).Order("created_at desc").Find(&reports)
	} else if role == string(models.RoleOfficer) {
		// Petugas hanya lihat laporan yang sudah Approved, Diproses, atau Selesai
		h.DB.Preload("User").Preload("Officer").
			Where("status IN ?", []string{
				string(models.StatusApproved),
				string(models.StatusInProcess),
				string(models.StatusDone),
			}).
			Order("created_at desc").Find(&reports)
	} else {
		// Admin lihat semua laporan
		h.DB.Preload("User").Preload("Officer").Order("created_at desc").Find(&reports)
	}

	c.JSON(http.StatusOK, reports)
}

func (h *ReportHandler) GetReportByID(c *gin.Context) {
	id := c.Param("id")
	var report models.Report

	if err := h.DB.Preload("User").Preload("Officer").First(&report, id).Error; err != nil {
		c.JSON(http.StatusNotFound, gin.H{"error": "Report not found"})
		return
	}

	c.JSON(http.StatusOK, report)
}

func (h *ReportHandler) UpdateReportStatus(c *gin.Context) {
	id := c.Param("id")
	var input struct {
		Status        string `json:"status" binding:"required"`
		Progress      *int   `json:"progress"`       // Optional: 0-100
		Feedback      string `json:"feedback"`       // Optional: officer notes
		EvidenceImage string `json:"evidence_image"` // Optional: proof image URL
	}

	if err := c.ShouldBindJSON(&input); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	var report models.Report
	if err := h.DB.First(&report, id).Error; err != nil {
		c.JSON(http.StatusNotFound, gin.H{"error": "Report not found"})
		return
	}

	// Validasi: Petugas hanya bisa update laporan yang sudah Approved
	roleRaw, _ := c.Get("role")
	role := roleRaw.(string)

	if role == string(models.RoleOfficer) {
		if report.Status != models.StatusApproved && report.Status != models.StatusInProcess {
			c.JSON(http.StatusForbidden, gin.H{
				"error": "Petugas hanya bisa mengupdate laporan yang sudah disetujui admin",
			})
			return
		}
	}

	report.Status = models.ReportStatus(input.Status)

	// If status is being processed, assign officer
	if input.Status == string(models.StatusInProcess) {
		userIDRaw, _ := c.Get("user_id")
		officerID := uint(userIDRaw.(float64))
		report.OfficerID = &officerID
	}

	// Update optional fields if provided
	if input.Progress != nil {
		report.Progress = *input.Progress
	}
	if input.Feedback != "" {
		report.Feedback = input.Feedback
	}
	if input.EvidenceImage != "" {
		report.EvidenceImage = input.EvidenceImage
	}

	h.DB.Save(&report)

	c.JSON(http.StatusOK, gin.H{
		"message": "Report status updated",
		"report":  report,
	})
}

func (h *ReportHandler) ApproveReport(c *gin.Context) {
	id := c.Param("id")

	var report models.Report
	if err := h.DB.First(&report, id).Error; err != nil {
		c.JSON(http.StatusNotFound, gin.H{"error": "Report not found"})
		return
	}

	// Validasi: Hanya laporan dengan status Pending yang bisa di-approve
	if report.Status != models.StatusPending {
		c.JSON(http.StatusBadRequest, gin.H{
			"error": "Hanya laporan dengan status Pending yang bisa disetujui",
		})
		return
	}

	// Update status menjadi Approved
	report.Status = models.StatusApproved
	h.DB.Save(&report)

	c.JSON(http.StatusOK, gin.H{
		"message": "Laporan berhasil disetujui",
		"report":  report,
	})
}

func (h *ReportHandler) RejectReport(c *gin.Context) {
	id := c.Param("id")

	var input struct {
		Reason string `json:"reason" binding:"required"`
	}

	if err := c.ShouldBindJSON(&input); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Alasan penolakan harus diisi"})
		return
	}

	var report models.Report
	if err := h.DB.First(&report, id).Error; err != nil {
		c.JSON(http.StatusNotFound, gin.H{"error": "Report not found"})
		return
	}

	// Validasi: Hanya laporan dengan status Pending yang bisa di-reject
	if report.Status != models.StatusPending {
		c.JSON(http.StatusBadRequest, gin.H{
			"error": "Hanya laporan dengan status Pending yang bisa ditolak",
		})
		return
	}

	// Update status menjadi Ditolak dan simpan alasan
	report.Status = models.StatusRejected
	report.Feedback = input.Reason
	h.DB.Save(&report)

	c.JSON(http.StatusOK, gin.H{
		"message": "Laporan berhasil ditolak",
		"report":  report,
	})
}

func (h *ReportHandler) DeleteReport(c *gin.Context) {
	id := c.Param("id")

	if err := h.DB.Delete(&models.Report{}, id).Error; err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	c.JSON(http.StatusOK, gin.H{"message": "Report deleted successfully"})
}
