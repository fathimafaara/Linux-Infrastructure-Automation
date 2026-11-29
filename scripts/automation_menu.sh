#!bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

while true
do
  echo "==================================="
  echo "LINUX AUTOMATION MENU"
  echo "=================================="
  echo "1. Automated Server Setup"
  echo "2. System Health Check"
  echo "3. File Management"
  echo "4. Service Management"
  echo "5. Automated Backup"
  echo "6. Log Management"
  echo "7. Network Management"
  echo "8. Exit"
  echo "==================================="

  read -p "Enter your choice: " choice

  case $choice in
     1) sudo bash "$SCRIPT_DIR/server_setup.sh" ;;
     2) bash "$SCRIPT_DIR/system_health.sh" ;;
     3) bash "$SCRIPT_DIR/file_management.sh" ;;
     4) sudo bash "$SCRIPT_DIR/service_management.sh" ;;
     5) bash "$SCRIPT_DIR/backup_system.sh" ;;
     6) bash "$SCRIPT_DIR/log_management.sh" ;;
     7) bash "$SCRIPT_DIR/network_check.sh" ;;
     8) echo "Exiting menu."; exit 0 ;;
     *) echo "Invalid choice!" ;;
  esac

  echo 
  read -p "Press Enter to return to menu..."
done
