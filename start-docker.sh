#!/bin/bash

# Script untuk menjalankan Docker Compose dengan berbagai opsi
# Usage: ./start-docker.sh [option]

echo "=== Jaga Lingkungan Docker Manager ==="
echo ""

# Fungsi untuk menampilkan menu
show_menu() {
    echo "Pilih mode yang ingin digunakan:"
    echo "1. Docker dengan PostgreSQL di port 5434 (Default - Recommended)"
    echo "2. Docker tanpa PostgreSQL (gunakan PostgreSQL lokal di port 5432)"
    echo "3. Stop semua container"
    echo "4. Stop dan hapus semua container + volumes"
    echo "5. Lihat status container"
    echo "6. Lihat logs"
    echo ""
    read -p "Pilihan Anda (1-6): " choice
}

# Fungsi untuk menjalankan dengan PostgreSQL di port 5434
start_with_docker_db() {
    echo ""
    echo "🚀 Menjalankan Docker dengan PostgreSQL di port 5434..."
    echo "   PostgreSQL: localhost:5434"
    echo "   Backend API: localhost:8080"
    echo ""
    docker-compose up -d
    echo ""
    echo "✅ Container berhasil dijalankan!"
    echo "   Akses backend di: http://localhost:8080"
    echo "   PostgreSQL di: localhost:5434"
}

# Fungsi untuk menjalankan tanpa PostgreSQL
start_without_db() {
    echo ""
    echo "🚀 Menjalankan Docker tanpa PostgreSQL container..."
    echo "   Akan menggunakan PostgreSQL lokal di localhost:5432"
    echo "   Backend API: localhost:8080"
    echo ""
    
    # Cek apakah PostgreSQL lokal berjalan
    if lsof -Pi :5432 -sTCP:LISTEN -t >/dev/null 2>&1 ; then
        echo "✅ PostgreSQL lokal terdeteksi di port 5432"
        
        # Pastikan database jaga_lingkungan ada
        echo ""
        read -p "Apakah database 'jaga_lingkungan' sudah dibuat? (y/n): " db_exists
        if [ "$db_exists" != "y" ]; then
            echo ""
            echo "Silakan buat database terlebih dahulu dengan perintah:"
            echo "  psql -U postgres -c 'CREATE DATABASE jaga_lingkungan;'"
            echo ""
            read -p "Tekan Enter setelah database dibuat..."
        fi
        
        docker-compose -f docker-compose-no-db.yml up -d
        echo ""
        echo "✅ Container berhasil dijalankan!"
        echo "   Akses backend di: http://localhost:8080"
    else
        echo "❌ PostgreSQL lokal tidak terdeteksi di port 5432"
        echo "   Silakan jalankan PostgreSQL lokal terlebih dahulu"
        exit 1
    fi
}

# Fungsi untuk stop container
stop_containers() {
    echo ""
    echo "🛑 Menghentikan semua container..."
    docker-compose down
    docker-compose -f docker-compose-no-db.yml down 2>/dev/null
    echo "✅ Container berhasil dihentikan!"
}

# Fungsi untuk stop dan hapus volumes
stop_and_clean() {
    echo ""
    echo "🗑️  Menghentikan container dan menghapus volumes..."
    read -p "⚠️  Ini akan menghapus semua data di database Docker. Lanjutkan? (y/n): " confirm
    if [ "$confirm" = "y" ]; then
        docker-compose down -v
        docker-compose -f docker-compose-no-db.yml down -v 2>/dev/null
        echo "✅ Container dan volumes berhasil dihapus!"
    else
        echo "❌ Dibatalkan"
    fi
}

# Fungsi untuk melihat status
show_status() {
    echo ""
    echo "📊 Status Container:"
    docker-compose ps
    echo ""
    echo "📊 Port yang digunakan:"
    echo "Port 5432:" 
    lsof -i :5432 | grep LISTEN || echo "  Tidak ada"
    echo "Port 5434:"
    lsof -i :5434 | grep LISTEN || echo "  Tidak ada"
    echo "Port 8080:"
    lsof -i :8080 | grep LISTEN || echo "  Tidak ada"
}

# Fungsi untuk melihat logs
show_logs() {
    echo ""
    echo "📋 Logs (Ctrl+C untuk keluar):"
    docker-compose logs -f
}

# Main script
if [ "$1" = "1" ] || [ "$1" = "with-db" ]; then
    start_with_docker_db
elif [ "$1" = "2" ] || [ "$1" = "no-db" ]; then
    start_without_db
elif [ "$1" = "3" ] || [ "$1" = "stop" ]; then
    stop_containers
elif [ "$1" = "4" ] || [ "$1" = "clean" ]; then
    stop_and_clean
elif [ "$1" = "5" ] || [ "$1" = "status" ]; then
    show_status
elif [ "$1" = "6" ] || [ "$1" = "logs" ]; then
    show_logs
else
    show_menu
    case $choice in
        1) start_with_docker_db ;;
        2) start_without_db ;;
        3) stop_containers ;;
        4) stop_and_clean ;;
        5) show_status ;;
        6) show_logs ;;
        *) echo "❌ Pilihan tidak valid" ;;
    esac
fi
