#!/bin/bash

echo "=============================="
echo "  SOC MONITOR - LOG ANALYSIS  "
echo "=============================="
echo ""

LOG="/var/log/auth.log"

echo "[1] FAILED LOGIN ATTEMPTS:"
echo "------------------------------"
grep "Failed password" $LOG | tail -10

echo ""
echo "[2] TOP IPs BRUTE FORCING:"
echo "------------------------------"
grep "Failed password" $LOG | awk '{print $11}' | sort | uniq -c | sort -rn | head -10

echo ""
echo "[3] SUCCESSFUL LOGINS:"
echo "------------------------------"
grep "Accepted" $LOG | tail -5

echo ""
echo "[4] SUDO COMMANDS USED:"
echo "------------------------------"
grep "sudo" $LOG | grep "COMMAND" | tail -10

echo ""
echo "[5] NEW USER ACCOUNTS CREATED:"
echo "------------------------------"
grep "new user" $LOG | tail -5

echo ""
echo "[6] SYSTEM REBOOTS:"
echo "------------------------------"
grep "reboot" /var/log/syslog | tail -5

echo ""
echo "=============================="
echo "  SCAN COMPLETE"
echo "=============================="
