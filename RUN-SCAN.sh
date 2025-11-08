#!/bin/bash
# Find a target and run Nmap Xmas tree scan

echo "=== Step 1: Find devices on your network ==="
echo "Scanning network 192.168.1.0/24 for active devices..."
echo ""
nmap -sn 192.168.1.0/24 | grep -E "Nmap scan report|MAC Address"
echo ""
echo "=== Step 2: Run Xmas Tree Scan ==="
echo "Pick a device from above (NOT 192.168.1.195 which is your machine)"
echo "Common targets:"
echo "  - 192.168.1.1 (usually your router)"
echo "  - Other devices shown above"
echo ""
echo "Then run:"
echo "sudo nmap -sX <TARGET-IP>"
echo ""
echo "Example: sudo nmap -sX 192.168.1.1"

