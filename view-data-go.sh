#!/bin/bash

# Script wrapper untuk menjalankan view_data.go dengan environment variable yang benar
# App Jaga Lingkungan

# Set environment variables
export DB_HOST=localhost
export DB_PORT=5434
export DB_USER=postgres
export DB_PASSWORD=postgres
export DB_NAME=jaga_lingkungan
export DB_SSLMODE=disable

# Jalankan script Go
cd backend && go run scripts/view_data.go "$@"
