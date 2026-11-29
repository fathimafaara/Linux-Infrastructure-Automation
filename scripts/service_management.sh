#!/bin/bash

# Service Management
# Project 02 - Linux Infrastructure Automation

set -e

SERVICE="ssh"

echo "==============================="
echo "      SERVICE MANAGEMENT"
echo "==============================="

echo
echo  "[1] Checking service status..."

if systemctl is-active --quiet "$SERVICE"; then
   echo "$SERVICE service is running."
else
   echo "$SERVICE service is not running."
fi

echo
echo "[2] Starting service..."

sudo systemctl start "$SERVICE"
echo "Service started successfully."

echo
echo "[3] Checking service status..."

systemctl is-active "$SERVICE"

echo
echo "[4] Restarting service..."

sudo systemctl restart "$SERVICE"
echo "Service restarted successfully."

echo
echo "[5] Stopping service..."

sudo systemctl stop "$SERVICE"
echo "Service stopped successfully."

echo
echo "Service management completed!"
echo "===================================" 
