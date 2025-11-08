# Lab 1 - Network Traffic Capture and Analysis Guide

## Prerequisites
- tcpdump (Linux/Mac) or WinPcap/RawCap (Windows)
- nmap
- Wireshark
- Network access to another device on your network

## Step 1: Identify Network Interface

**On Linux/Mac:**
```bash
# List all network interfaces
ifconfig
# or
ip addr show
# Common interfaces: eth0, en0, wlan0, etc.
```

**On Windows:**
```cmd
ipconfig
# Note the interface name (e.g., "Ethernet adapter" or "Wireless adapter")
```

## Step 2: Capture Traffic with tcpdump

**On Linux/Mac:**
```bash
# Capture on interface (replace 'eth0' with your interface)
sudo tcpdump -i eth0 -w Lab1.pcap

# Or capture on all interfaces
sudo tcpdump -i any -w Lab1.pcap
```

**On Windows (using RawCap):**
```cmd
# First, identify interface number
RawCap.exe --list-interfaces

# Capture (replace X with interface number)
RawCap.exe X Lab1.pcap
```

**Alternative for Windows (using WinPcap with tcpdump):**
```cmd
tcpdump -i "Ethernet" -w Lab1.pcap
```

## Step 3: Generate Traffic

While tcpdump is running:
1. Open a web browser
2. Open 3-4 tabs to different websites (e.g., google.com, github.com, stackoverflow.com, etc.)
3. Let the pages load completely

## Step 4: Conduct Nmap Xmas Tree Scan

**Find another device on your network:**
```bash
# Find your network range (example output: 192.168.1.0/24)
ip route | grep default
# or on Windows: ipconfig (look for IPv4 Address and Subnet Mask)

# Scan a device on your network (replace IP with actual device IP)
# Xmas tree scan uses flags: FIN, PSH, URG
sudo nmap -sX <target-IP>
```

**Example:**
```bash
sudo nmap -sX 192.168.1.100
```

## Step 5: Stop the Capture

Press `Ctrl+C` in the terminal running tcpdump to stop the capture.

## Step 6: Analyze in Wireshark

1. Open Wireshark
2. File → Open → Select `Lab1.pcap`
3. To locate the Nmap scan:
   - Look for packets with source IP = your machine's IP
   - Filter: `ip.src == <your-IP>`
   - Look for TCP packets with FIN, PSH, URG flags set
   - Filter: `tcp.flags.fin == 1 && tcp.flags.psh == 1 && tcp.flags.urg == 1`
   - Check the time column - the scan will appear as a burst of packets
   - Look for packets to the target IP you scanned

## Tips for Finding the Scan:

1. **Time-based search**: Note when you started the nmap scan, then look at timestamps in Wireshark
2. **Flag-based filter**: Xmas tree scan sets FIN, PSH, URG flags
3. **Port range**: Nmap typically scans multiple ports sequentially
4. **Packet pattern**: You'll see many TCP packets with the same flags in quick succession
5. **Destination IP**: Filter by the IP address you scanned

## Answer Template for Questions:

### How is tcpdump useful for incident response?
- Real-time network monitoring
- Capturing evidence of network activity
- Analyzing traffic patterns
- Detecting anomalies
- Forensic analysis of network events

### How did you locate the beginning of the Nmap scan?
- Used Wireshark filters for TCP flags (FIN, PSH, URG)
- Filtered by destination IP address
- Looked for packet bursts in the timeline
- Identified the timestamp when scan started

### Compare NIDS vs Wireshark for incident response:
- NIDS: Real-time detection, automated alerts, continuous monitoring
- Wireshark: Manual analysis, detailed packet inspection, post-incident forensics
- NIDS: Can miss encrypted traffic, requires tuning
- Wireshark: Requires expertise, time-consuming for large captures
- NIDS: Proactive, Wireshark: Reactive/Investigative

