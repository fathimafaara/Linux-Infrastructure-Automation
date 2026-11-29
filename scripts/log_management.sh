#!bin/bash

# Log Managment System
# Project 02 - Linux Infrastructure Automation

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

LOG_DIR="$PROJECT_DIR/logs"
REPORT_DIR="$PROJECT_DIR/reports"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
REPORT_FILE="$REPORT_DIR/log_management_report_$TIMESTAMP.txt"

echo "====================================================="
echo "            LOG MANAGEMENT SYSTEM"
echo "====================================================="

echo 
echo "[1] Checking log directory..."

if [ ! -d"LOG_DIR" ]; then
  echo "Log directory not found."
  exit 1
fi

echo "Log directory found."

echo
echo "[2] Listing available log files..."

find "$LOG_DIR" -maxdepth 1 -type f -print

echo
echo "[3] Checking log file sizes..."

du -ah "$LOG_DIR"

echo
echo "[4] Creating log management report..."

mkdir -p "$REPORT_DIR"

{

  echo "LOG MANAGEMENT REPORT"
  echo "Generated: $TIMESTAMP"
  echo
  echo "Available Log Files:"
  find "$LOG_DIR" -maxdepth 1 -type f -printf '%f\n'
  echo
  echo "Log Directory Size:"
  du -sh "$LOG_DIR"
} > "$REPORT_FILE"

echo "Report Created Successfully."

echo
echo "[5] Verifying report..."

if [ -f "$REPORT_FILE" ]; then
  echo "Report verified successfully."
  ls -lh "$REPORT_FILE"

else
  echo "Report verification failed!"
  exit 1
fi

echo
echo "Log manageement completed!"
echo "========================================"
