#!/bin/bash
# Lab 1 - Network Traffic Capture and Analysis
# Commands for Linux/Mac systems

echo "=== Lab 1: Network Traffic Capture and Analysis ==="
echo ""

# Step 1: Identify network interface
echo "Step 1: Identifying network interfaces..."
echo "Available interfaces:"
ifconfig | grep -E "^[a-z]|inet " || ip addr show
echo ""
echo "Please note your active network interface (e.g., eth0, en0, wlan0)"
echo ""

# Step 2: Start tcpdump capture
echo "Step 2: Starting tcpdump capture..."
echo "Command to run (replace 'eth0' with your interface):"
echo "sudo tcpdump -i eth0 -w Lab1.pcap"
echo ""
echo "OR capture on all interfaces:"
echo "sudo tcpdump -i any -w Lab1.pcap"
echo ""
echo "Press Ctrl+C to stop the capture after completing steps 3 and 4"
echo ""

# Step 3: Generate web traffic
echo "Step 3: While tcpdump is running:"
echo "- Open a web browser"
echo "- Open 3-4 tabs to different websites"
echo "- Let pages load completely"
echo ""

# Step 4: Nmap Xmas tree scan
echo "Step 4: Conduct Nmap Xmas tree scan"
echo "First, find a device on your network:"
echo "  Find your network: ip route | grep default"
echo "  Or check: ifconfig | grep 'inet '"
echo ""
echo "Then scan a device (replace with actual IP):"
echo "sudo nmap -sX <target-IP>"
echo ""
echo "Example: sudo nmap -sX 192.168.1.100"
echo ""

# Step 5: Stop capture
echo "Step 5: After nmap scan completes, press Ctrl+C in tcpdump terminal"
echo ""

# Step 6: Analyze in Wireshark
echo "Step 6: Open Lab1.pcap in Wireshark"
echo "Useful filters to find the scan:"
echo "  - tcp.flags.fin == 1 && tcp.flags.psh == 1 && tcp.flags.urg == 1"
echo "  - ip.dst == <target-IP>"
echo "  - ip.src == <your-IP>"
echo ""

echo "=== Lab Complete ==="

