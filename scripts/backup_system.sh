#!/bin/bash

# Automated Backup System
# Project 02 - Linux  Infrastructure Automation

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

SOURCE="$PROJECT_DIR/workspace"
BACKUP_DIR="$PROJECT_DIR/backups"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/workspace_backup_$TIMESTAMP.tar.gz"

echo "==================================="
echo "      AUTOMATED BACKUP SYSTEM      "
echo "==================================="

echo
echo "[1] Checking source directory..."

if [ ! -d "$SOURCE" ]; then
   echo "Source directory not found!"
   exit 1
fi

echo "Source directory found."

echo
echo "[2] Creating backup directory..."

mkdir -p "$BACKUP_DIR"

echo "Backup directory ready."

echo
echo "[3] Creating compressed backup..."

tar -czf "$BACKUP_FILE" -C "$PROJECT_DIR" workspace

echo "Backup created sucessfully."

echo
echo "[4] Verifying backup..."

if [ -f "$BACKUP_FILE" ]; then
    echo "Backup verified successfully."
    ls -lh "$BACKUP_FILE"
else
   echo "Backup verification failed!"
   exit 1
fi

echo
echo "Automated backup completed!"
echo "================================================"
