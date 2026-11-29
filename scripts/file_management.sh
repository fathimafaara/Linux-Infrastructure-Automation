#!/bin/bash

# Automated Directory & File Management
# Project 02 - Linux Infrastructure Automation

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

WORKSPACE="$PROJECT_DIR/workspace"

echo "======================================="
echo " AUTOMATED FILE MANAGEMENT"
echo "======================================="

echo "[1] Creating directories..."

mkdir -p "$WORKSPACE/documents"
mkdir -p "$WORKSPACE/images"
mkdir -p "$WORKSPACE/archives"

echo "Directories created sucessfully."

echo
echo "[2] Creating sample files..."

touch "$WORKSPACE/documents/file1.txt"
touch "$WORKSPACE/documents/file2.txt"
touch "$WORKSPACE/images/image1.txt"

echo "Sample files created" 

echo
echo "[3] Checking file existance..."

if [ -f "$WORKSPACE/documents/file1.txt" ]; then 
   echo "file1.txt exists."
else
   echo "file1.txt not found."
fi


echo
echo "[4] Organizing files..."

mv "$WORKSPACE/documents/file2.txt" "$WORKSPACE/archives/"

echo "File organization completed."

echo
echo "[5] Displaying directory contents..."

find "$WORKSPACE" -type f -o -type d

echo
echo "File management completed sucessfully!"
echo "======================================="
