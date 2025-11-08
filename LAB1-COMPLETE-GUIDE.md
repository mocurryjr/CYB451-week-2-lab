# Lab 1 - Complete Step-by-Step Guide

## Your Network Information
- **Interface**: `en0`
- **Your IP**: `192.168.1.195`
- **Target Device**: `192.168.1.254` (router - safe to scan)

---

## STEP 1: Start Packet Capture

Open Terminal and run:
```bash
sudo tcpdump -i en0 -w ~/Lab1.pcap
```

**IMPORTANT**: Keep this terminal window open! The capture is running.
- You'll see packet counts increasing
- Don't close this terminal yet

---

## STEP 2: Generate Web Traffic

While tcpdump is running:
1. Open your web browser (Safari, Chrome, or Firefox)
2. Open 3-4 tabs and visit different websites:
   - https://www.google.com
   - https://www.github.com
   - https://www.stackoverflow.com
   - https://www.reddit.com
3. Let all pages fully load
4. Wait about 10-15 seconds

---

## STEP 3: Run Nmap Xmas Tree Scan

Open a **NEW Terminal window** (keep tcpdump running in the first one) and run:
```bash
sudo nmap -sX 192.168.1.254
```

Wait for the scan to complete. It will show results like:
```
Starting Nmap...
Nmap scan report for 192.168.1.254
Host is up...
```

---

## STEP 4: Stop the Capture

Go back to the **first terminal** (where tcpdump is running) and press:
```
Ctrl + C
```

You should see something like:
```
X packets captured
X packets received by filter
```

The file `Lab1.pcap` is now saved in your home directory.

---

## STEP 5: Open in Wireshark

1. Open Wireshark (Applications folder or Spotlight search)
2. Go to: **File → Open**
3. Navigate to your home folder (`/Users/michaelcurry`)
4. Select `Lab1.pcap`
5. Click **Open**

---

## STEP 6: Find the Nmap Scan

### Method 1: Filter by TCP Flags (Easiest)
In the filter bar at the top of Wireshark, type:
```
tcp.flags.fin == 1 && tcp.flags.psh == 1 && tcp.flags.urg == 1
```
Press Enter. This shows only Xmas tree scan packets.

### Method 2: Filter by Target IP
```
ip.dst == 192.168.1.254
```

### Method 3: Combine Both
```
(tcp.flags.fin == 1 && tcp.flags.psh == 1 && tcp.flags.urg == 1) && ip.dst == 192.168.1.254
```

**What you'll see:**
- A burst of packets with FIN, PSH, URG flags
- Multiple destination ports being scanned
- Source IP = 192.168.1.195 (your machine)
- Destination IP = 192.168.1.254 (router)

**To find the START of the scan:**
- Look at the timestamp column
- The scan appears as a cluster of packets
- Note the exact time when the first Xmas tree packet appears

---

## STEP 7: Take Screenshots

You need screenshots of:
1. ✅ Terminal showing tcpdump running
2. ✅ Terminal showing nmap command and results
3. ✅ Wireshark showing the filtered scan packets
4. ✅ Wireshark packet details showing FIN, PSH, URG flags

**To see packet flags in Wireshark:**
- Click on a packet in the list
- In the middle pane, expand "Transmission Control Protocol"
- Look for "Flags" section showing: FIN, PSH, URG

---

## STEP 8: Answer the Questions

See the submission template for detailed answers to:
1. How is tcpdump useful for incident response?
2. How did you locate the beginning of the Nmap scan?
3. Compare NIDS vs Wireshark for incident response

---

## Troubleshooting

**If tcpdump says "permission denied":**
- Make sure you're using `sudo`

**If you can't find the scan in Wireshark:**
- Make sure you ran the nmap scan while tcpdump was running
- Check the timestamp - look for when you ran the scan
- Try the filter: `ip.src == 192.168.1.195 && ip.dst == 192.168.1.254`

**If Wireshark won't open:**
- Try: `open -a Wireshark`
- Or download from wireshark.org

