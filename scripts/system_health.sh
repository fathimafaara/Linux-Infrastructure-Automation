#!/bin/bash

# System Infrastructure  & Health Check
# Project 02 - Linux Infrastructure Automation

set -e

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

REPORT_FILE="$PROJECT_DIR/reports/system_health_report.txt"

{

  echo "=============================================="
  echo "           SYSTEM HEALTH REPORT               "
  echo "=============================================="
  echo "Date: $(date)"
  echo

  echo  "----- HOSTNAME -----"
  hostname
  echo

  echo "----- OPERATING SYSTEM -----"
  grep PRETTY_NAME /etc/os-release
  echo
 
  echo "----- KERNAL VERSION -----"
  uname -r
  echo

  echo "----- SYSTEM UPTIME -----"
  uptime -p
  echo

  echo "----- CPU INFORMATION -----"
  lscpu | grep -E "Model name|CPU\(s\)"
  echo

  echo "----- MEMORY USAGE -----"
  free -h
  echo

  echo "----- DISK USAGE -----"
  df -h
  echo

 echo "System health report completed."
 echo "========================================="


 } | tee "$REPORT_FILE"
