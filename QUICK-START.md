# Lab 1 - Quick Start Commands

## Your Network Info
- **Active Interface**: `en0`
- **Your IP**: `192.168.1.195`
- **Network**: `192.168.1.0/24`

## Step-by-Step Commands

### 1. Start Packet Capture
Open a terminal and run:
```bash
sudo tcpdump -i en0 -w Lab1.pcap
```
**Keep this terminal open!** The capture is running.

### 2. Generate Web Traffic
While tcpdump is running:
- Open Safari/Chrome/Firefox
- Open 3-4 tabs to different sites:
  - https://www.google.com
  - https://www.github.com
  - https://www.stackoverflow.com
  - https://www.reddit.com
- Let all pages fully load

### 3. Find a Target Device
Open a **NEW terminal** and find devices on your network:
```bash
# Scan your network to find active devices
nmap -sn 192.168.1.0/24
```
This will show you other devices. Pick one (NOT your own IP 192.168.1.195).

### 4. Run Nmap Xmas Tree Scan
In the same new terminal:
```bash
sudo nmap -sX <TARGET-IP>
```
Replace `<TARGET-IP>` with an IP from step 3 (e.g., `192.168.1.1` for router, or another device).

### 5. Stop the Capture
Go back to the tcpdump terminal and press `Ctrl+C` to stop.

### 6. Open in Wireshark
```bash
open Lab1.pcap
```
Or manually: Open Wireshark → File → Open → Select `Lab1.pcap`

### 7. Find the Nmap Scan in Wireshark

**Method 1: Filter by TCP Flags**
```
tcp.flags.fin == 1 && tcp.flags.psh == 1 && tcp.flags.urg == 1
```

**Method 2: Filter by Target IP**
```
ip.dst == <TARGET-IP>
```
(Replace with the IP you scanned)

**Method 3: Combine Both**
```
(tcp.flags.fin == 1 && tcp.flags.psh == 1 && tcp.flags.urg == 1) && ip.dst == <TARGET-IP>
```

**What to look for:**
- Burst of packets with FIN, PSH, URG flags set
- Multiple destination ports being probed
- Source IP = 192.168.1.195 (your machine)
- Destination IP = the device you scanned
- Timestamp when the scan started

## Screenshots Needed

1. **tcpdump running** - Terminal showing capture in progress
2. **nmap command** - Terminal showing `nmap -sX` command and results
3. **Wireshark scan location** - Wireshark showing filtered packets with Xmas tree flags
4. **Packet details** - Wireshark packet details pane showing FIN, PSH, URG flags

## Tips

- The Xmas tree scan will appear as a cluster of packets in the timeline
- Look for the timestamp right before/after you ran the nmap command
- The scan typically probes many ports (1-1000 or more) in quick succession
- Each packet will have the same three flags: FIN, PSH, URG

