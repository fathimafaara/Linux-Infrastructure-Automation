#!bin/bash

# Automated Server Setup
# Project 02 - Linux Infrastructure Automation

set -e

# Check administrator privileges

if ["$EUID" -ne 0 ]; then
   echo "Error: Please run this script with sudo."
   exit 1
fi

# Find project directory

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

# Create log file

LOG_FILE="$PROJECT_DIR/logs/server_setup.log"

exec > >(tee -a "$LOG_FILE") 2>&1

echo "============================================="
echo "           AUTOMATED SERVER SETUP            "
echo "============================================="
echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo

echo "[1] Updating package information..."
apt update

echo
echo "[2] Installing essential utilities..."

apt install -y curl wget git tree htop unzip

echo
echo "[3] Checking installed utilities..."

for package in curl wget git tree htop unzip
do
  if command -v "$package" &> /dev/null; then
     echo  "$package: Installed"
  else
     echo "$package: Not found"
  fi
done

echo
echo "Server setup completed successfully!"
echo "Log saved to: $LOG_FILE"
echo "===================================="
