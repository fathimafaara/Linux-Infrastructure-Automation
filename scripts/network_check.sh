#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

REPORT_DIR="$PROJECT_DIR/reports"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
REPORT="$REPORT_DIR/network_report_$TIMESTAMP.txt"

echo "NETWORK & CONNECTIVITY CHECK"

echo "[1] Network interfaces"
ip -brief address

echo "[2] Default gateway"
ip route

echo "[3] Internet connectivity"
if ping -c 3 8.8.8.8; then
   echo "Internet connection is working."
else
   echo "Internet connection check failed."
fi

echo "[4] Creating report"
mkdir -p "$REPORT_DIR"

{

   echo "Network Connectivity Report"
   date
   ip -brief address
   ip route
   ping -c 3 8.8.8.8

} > "$REPORT" 2>&1

echo "[5] Report Verification"
ls -lh "$REPORT"

echo "Network check completed!"
