#!/bin/bash

# Script untuk menghentikan PostgreSQL lokal
# Gunakan ini jika Anda ingin menggunakan Docker PostgreSQL di port 5432

echo "=== Stop Local PostgreSQL ==="
echo ""

# Cek apakah PostgreSQL berjalan di port 5432
if ! lsof -Pi :5432 -sTCP:LISTEN -t >/dev/null 2>&1 ; then
    echo "✅ PostgreSQL tidak berjalan di port 5432"
    exit 0
fi

echo "PostgreSQL terdeteksi di port 5432"
echo ""

# Deteksi jenis instalasi PostgreSQL
if ps aux | grep -v grep | grep "/Library/PostgreSQL" > /dev/null; then
    echo "Terdeteksi: PostgreSQL dari EnterpriseDB installer"
    echo ""
    echo "Untuk menghentikan PostgreSQL 18:"
    echo "  sudo /Library/PostgreSQL/18/bin/pg_ctl stop -D /Library/PostgreSQL/18/data"
    echo ""
    read -p "Jalankan perintah di atas? (y/n): " confirm
    if [ "$confirm" = "y" ]; then
        sudo /Library/PostgreSQL/18/bin/pg_ctl stop -D /Library/PostgreSQL/18/data
        echo "✅ PostgreSQL berhasil dihentikan"
    fi
    
elif ps aux | grep -v grep | grep "Postgres.app" > /dev/null; then
    echo "Terdeteksi: Postgres.app"
    echo ""
    echo "Silakan hentikan Postgres.app melalui menu bar icon"
    echo "atau gunakan perintah:"
    echo "  killall postgres"
    
elif command -v brew >/dev/null 2>&1 && brew services list | grep postgresql > /dev/null; then
    echo "Terdeteksi: PostgreSQL dari Homebrew"
    echo ""
    read -p "Hentikan PostgreSQL service? (y/n): " confirm
    if [ "$confirm" = "y" ]; then
        brew services stop postgresql
        echo "✅ PostgreSQL berhasil dihentikan"
    fi
    
else
    echo "Tidak dapat mendeteksi jenis instalasi PostgreSQL"
    echo ""
    echo "Silakan hentikan secara manual atau gunakan:"
    echo "  sudo pkill -u postgres postgres"
fi

echo ""
echo "Untuk mencegah PostgreSQL start otomatis saat boot:"
echo ""
echo "Jika menggunakan EnterpriseDB:"
echo "  sudo launchctl unload /Library/LaunchDaemons/com.edb.launchd.postgresql-18.plist"
echo ""
echo "Jika menggunakan Homebrew:"
echo "  brew services stop postgresql"
echo ""
echo "Jika menggunakan Postgres.app:"
echo "  Buka Preferences > uncheck 'Start at Login'"
