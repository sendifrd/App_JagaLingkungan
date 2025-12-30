#!/bin/bash

# Script untuk melihat data di database PostgreSQL
# App Jaga Lingkungan

# Warna untuk output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Fungsi untuk menampilkan header
print_header() {
    echo -e "${BLUE}================================${NC}"
    echo -e "${GREEN}$1${NC}"
    echo -e "${BLUE}================================${NC}"
}

# Fungsi untuk menampilkan error
print_error() {
    echo -e "${RED}Error: $1${NC}"
}

# Cek apakah container database berjalan
check_database() {
    if ! docker ps | grep -q jaga_lingkungan_db; then
        print_error "Database container tidak berjalan!"
        echo "Jalankan: docker-compose up -d postgres"
        exit 1
    fi
}

# Fungsi untuk menjalankan query
run_query() {
    docker exec -it jaga_lingkungan_db psql -U postgres -d jaga_lingkungan -c "$1"
}

# Menu utama
show_menu() {
    echo ""
    print_header "DATABASE VIEWER - JAGA LINGKUNGAN"
    echo ""
    echo "Pilih opsi:"
    echo "1.  Lihat semua users"
    echo "2.  Lihat users berdasarkan role"
    echo "3.  Lihat semua reports"
    echo "4.  Lihat reports berdasarkan status"
    echo "5.  Lihat reports berdasarkan category"
    echo "6.  Lihat statistik reports"
    echo "7.  Lihat educations"
    echo "8.  Lihat struktur tabel"
    echo "9.  Lihat reports dengan detail user"
    echo "10. Lihat laporan hari ini"
    echo "11. Lihat laporan minggu ini"
    echo "12. Lihat laporan bulan ini"
    echo "13. Lihat reporter paling aktif"
    echo "14. Backup database"
    echo "15. Masuk ke psql (interactive)"
    echo "0.  Keluar"
    echo ""
    echo -n "Pilihan Anda: "
}

# Fungsi untuk melihat users
view_users() {
    print_header "SEMUA USERS"
    run_query "SELECT id, name, email, role, phone, TO_CHAR(created_at, 'YYYY-MM-DD HH24:MI:SS') as created_at FROM users ORDER BY created_at DESC;"
}

# Fungsi untuk melihat users by role
view_users_by_role() {
    echo ""
    echo "Pilih role:"
    echo "1. Admin"
    echo "2. Officer"
    echo "3. Citizen"
    echo -n "Pilihan: "
    read role_choice
    
    case $role_choice in
        1) role="admin" ;;
        2) role="officer" ;;
        3) role="citizen" ;;
        *) print_error "Pilihan tidak valid"; return ;;
    esac
    
    print_header "USERS - ROLE: ${role^^}"
    run_query "SELECT id, name, email, role, phone, TO_CHAR(created_at, 'YYYY-MM-DD HH24:MI:SS') as created_at FROM users WHERE role = '$role' ORDER BY created_at DESC;"
}

# Fungsi untuk melihat reports
view_reports() {
    print_header "SEMUA REPORTS"
    run_query "SELECT id, title, status, category, TO_CHAR(created_at, 'YYYY-MM-DD HH24:MI:SS') as created_at FROM reports ORDER BY created_at DESC LIMIT 20;"
}

# Fungsi untuk melihat reports by status
view_reports_by_status() {
    echo ""
    echo "Pilih status:"
    echo "1. Pending"
    echo "2. Approved"
    echo "3. In Progress"
    echo "4. Completed"
    echo "5. Rejected"
    echo -n "Pilihan: "
    read status_choice
    
    case $status_choice in
        1) status="pending" ;;
        2) status="approved" ;;
        3) status="in_progress" ;;
        4) status="completed" ;;
        5) status="rejected" ;;
        *) print_error "Pilihan tidak valid"; return ;;
    esac
    
    print_header "REPORTS - STATUS: ${status^^}"
    run_query "SELECT id, title, status, category, TO_CHAR(created_at, 'YYYY-MM-DD HH24:MI:SS') as created_at FROM reports WHERE status = '$status' ORDER BY created_at DESC;"
}

# Fungsi untuk melihat reports by category
view_reports_by_category() {
    echo ""
    echo "Pilih category:"
    echo "1. Sampah"
    echo "2. Jalan"
    echo "3. Lampu"
    echo "4. Drainase"
    echo "5. Lainnya"
    echo -n "Pilihan: "
    read cat_choice
    
    case $cat_choice in
        1) category="sampah" ;;
        2) category="jalan" ;;
        3) category="lampu" ;;
        4) category="drainase" ;;
        5) category="lainnya" ;;
        *) print_error "Pilihan tidak valid"; return ;;
    esac
    
    print_header "REPORTS - CATEGORY: ${category^^}"
    run_query "SELECT id, title, status, category, TO_CHAR(created_at, 'YYYY-MM-DD HH24:MI:SS') as created_at FROM reports WHERE category = '$category' ORDER BY created_at DESC;"
}

# Fungsi untuk melihat statistik
view_statistics() {
    print_header "STATISTIK REPORTS"
    
    echo -e "\n${YELLOW}Total Reports per Status:${NC}"
    run_query "SELECT status, COUNT(*) as total FROM reports GROUP BY status ORDER BY total DESC;"
    
    echo -e "\n${YELLOW}Total Reports per Category:${NC}"
    run_query "SELECT category, COUNT(*) as total FROM reports GROUP BY category ORDER BY total DESC;"
    
    echo -e "\n${YELLOW}Total Users per Role:${NC}"
    run_query "SELECT role, COUNT(*) as total FROM users GROUP BY role ORDER BY total DESC;"
}

# Fungsi untuk melihat educations
view_educations() {
    print_header "EDUCATIONS"
    run_query "SELECT id, title, category, TO_CHAR(created_at, 'YYYY-MM-DD HH24:MI:SS') as created_at FROM educations ORDER BY created_at DESC;"
}

# Fungsi untuk melihat struktur tabel
view_table_structure() {
    print_header "STRUKTUR TABEL"
    
    echo -e "\n${YELLOW}Tabel Users:${NC}"
    run_query "\d users"
    
    echo -e "\n${YELLOW}Tabel Reports:${NC}"
    run_query "\d reports"
    
    echo -e "\n${YELLOW}Tabel Educations:${NC}"
    run_query "\d educations"
}

# Fungsi untuk melihat reports dengan detail user
view_reports_with_user() {
    print_header "REPORTS DENGAN DETAIL USER"
    run_query "SELECT r.id, r.title, r.status, r.category, u.name as reporter_name, u.email as reporter_email, TO_CHAR(r.created_at, 'YYYY-MM-DD HH24:MI:SS') as created_at FROM reports r LEFT JOIN users u ON r.user_id = u.id ORDER BY r.created_at DESC LIMIT 20;"
}

# Fungsi untuk melihat laporan hari ini
view_today_reports() {
    print_header "LAPORAN HARI INI"
    run_query "SELECT id, title, status, category, TO_CHAR(created_at, 'YYYY-MM-DD HH24:MI:SS') as created_at FROM reports WHERE DATE(created_at) = CURRENT_DATE ORDER BY created_at DESC;"
}

# Fungsi untuk melihat laporan minggu ini
view_week_reports() {
    print_header "LAPORAN MINGGU INI"
    run_query "SELECT id, title, status, category, TO_CHAR(created_at, 'YYYY-MM-DD HH24:MI:SS') as created_at FROM reports WHERE created_at >= DATE_TRUNC('week', CURRENT_DATE) ORDER BY created_at DESC;"
}

# Fungsi untuk melihat laporan bulan ini
view_month_reports() {
    print_header "LAPORAN BULAN INI"
    run_query "SELECT id, title, status, category, TO_CHAR(created_at, 'YYYY-MM-DD HH24:MI:SS') as created_at FROM reports WHERE created_at >= DATE_TRUNC('month', CURRENT_DATE) ORDER BY created_at DESC;"
}

# Fungsi untuk melihat reporter paling aktif
view_top_reporters() {
    print_header "REPORTER PALING AKTIF"
    run_query "SELECT u.name, u.email, COUNT(r.id) as total_reports FROM users u LEFT JOIN reports r ON u.id = r.user_id GROUP BY u.id, u.name, u.email ORDER BY total_reports DESC LIMIT 10;"
}

# Fungsi untuk backup database
backup_database() {
    print_header "BACKUP DATABASE"
    
    backup_file="backup_jaga_lingkungan_$(date +%Y%m%d_%H%M%S).sql"
    
    echo "Membuat backup ke: $backup_file"
    docker exec jaga_lingkungan_db pg_dump -U postgres jaga_lingkungan > "$backup_file"
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}Backup berhasil dibuat: $backup_file${NC}"
    else
        print_error "Backup gagal!"
    fi
}

# Fungsi untuk masuk ke psql
enter_psql() {
    print_header "MASUK KE PSQL INTERACTIVE"
    echo "Ketik \\q untuk keluar dari psql"
    echo ""
    docker exec -it jaga_lingkungan_db psql -U postgres -d jaga_lingkungan
}

# Main loop
main() {
    # Cek database
    check_database
    
    while true; do
        show_menu
        read choice
        
        case $choice in
            1) view_users ;;
            2) view_users_by_role ;;
            3) view_reports ;;
            4) view_reports_by_status ;;
            5) view_reports_by_category ;;
            6) view_statistics ;;
            7) view_educations ;;
            8) view_table_structure ;;
            9) view_reports_with_user ;;
            10) view_today_reports ;;
            11) view_week_reports ;;
            12) view_month_reports ;;
            13) view_top_reporters ;;
            14) backup_database ;;
            15) enter_psql ;;
            0) 
                echo -e "${GREEN}Terima kasih!${NC}"
                exit 0
                ;;
            *)
                print_error "Pilihan tidak valid!"
                ;;
        esac
        
        echo ""
        echo -n "Tekan Enter untuk melanjutkan..."
        read
    done
}

# Jalankan program
main
