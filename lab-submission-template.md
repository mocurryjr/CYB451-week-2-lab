# Course #/Title: [INSERT COURSE NUMBER AND TITLE]
## Assignment Title: Week One Lab
**Name:** [YOUR NAME]  
**Date:** [DATE]

---

## Host Analysis Sub Task

### Task 1: Packet Capture with tcpdump
[Describe the process of capturing packets using tcpdump. Include:
- Which network interface was used
- Duration of capture
- Types of traffic generated (web browsing)]

### Task 2: Nmap Xmas Tree Scan
[Describe the nmap scan:
- Target device IP address
- Command used: `nmap -sX <target-IP>`
- Results of the scan]

### Task 3: Capture Completion
[Note when the capture was stopped and file saved as Lab1.pcap]

---

## Intrusion Detection Sub Task

### Locating the Nmap Scan in Wireshark

[Describe the process of locating the scan:
- Filters used in Wireshark
- Characteristics of the Xmas tree scan packets
- Timestamp when scan began
- Number of packets captured during scan]

---

## Questions

### 1. How is tcpdump useful for incident response?

tcpdump is valuable for incident response in several ways:

- **Real-time network monitoring**: Allows security analysts to monitor network traffic in real-time, enabling immediate detection of suspicious activities or ongoing attacks.

- **Evidence collection**: Captures raw network packets that serve as forensic evidence, preserving a record of network communications during security incidents.

- **Traffic analysis**: Enables detailed examination of network protocols, packet contents, and communication patterns to identify malicious behavior or policy violations.

- **Baseline establishment**: Helps establish normal network traffic patterns, making it easier to identify anomalies and deviations that may indicate security incidents.

- **Non-intrusive monitoring**: Provides passive monitoring capabilities without disrupting network operations or alerting potential attackers.

### 2. How did you locate the beginning of the Nmap scan? Provide screenshot(s).

[INSERT SCREENSHOT(S) HERE]

To locate the beginning of the Nmap scan in Wireshark, I used the following approach:

1. **Applied TCP flag filter**: Used the Wireshark filter `tcp.flags.fin == 1 && tcp.flags.psh == 1 && tcp.flags.urg == 1` to identify Xmas tree scan packets, which set the FIN, PSH, and URG flags simultaneously.

2. **Filtered by destination IP**: Applied a filter for the target IP address that was scanned (e.g., `ip.dst == <target-IP>`) to isolate packets sent to that specific device.

3. **Examined packet timeline**: Reviewed the packet list sorted by time to identify a burst of packets with the characteristic Xmas tree flags, which indicated the start of the scan.

4. **Verified packet characteristics**: Confirmed the packets showed:
   - Multiple destination ports being probed sequentially
   - Consistent TCP flags (FIN, PSH, URG)
   - Rapid succession of packets (typical of port scanning)
   - Source IP matching my machine's IP address

5. **Noted timestamp**: Recorded the exact timestamp when the first Xmas tree packet appeared, marking the beginning of the scan.

### 3. Compare and contrast the use of a network-based intrusion detection system (NIDS) and Wireshark for incident response? (3-5 bullet points)

- **Automation vs. Manual Analysis**: NIDS provides automated, real-time detection and alerting of suspicious network activities based on predefined rules and signatures, while Wireshark requires manual analysis and interpretation by security analysts, making it more time-intensive but allowing for deeper investigation.

- **Proactive vs. Reactive Approach**: NIDS operates continuously in the background, proactively monitoring network traffic and generating alerts when anomalies are detected, whereas Wireshark is typically used reactively after an incident is suspected or discovered to perform detailed forensic analysis of captured traffic.

- **Scalability and Coverage**: NIDS can monitor high-volume network traffic across multiple segments simultaneously and process large amounts of data in real-time, while Wireshark is better suited for analyzing specific captures or network segments and may struggle with extremely large packet captures.

- **Detection Capabilities**: NIDS excels at identifying known attack patterns and signatures through rule-based detection, but may miss novel or encrypted attacks, while Wireshark provides complete visibility into packet contents (when not encrypted) and allows analysts to identify subtle patterns or custom attack methods that signature-based systems might miss.

- **Resource Requirements and Expertise**: NIDS systems require initial configuration and tuning but can operate with minimal ongoing intervention, while Wireshark analysis demands significant expertise in network protocols and security analysis, making it more resource-intensive in terms of human capital but providing unmatched flexibility in investigation.

---

## Screenshots

[INSERT ALL SCREENSHOTS AT THE END OF THE DOCUMENT]

1. Screenshot of tcpdump capture in progress
2. Screenshot of nmap Xmas tree scan command and results
3. Screenshot of Wireshark showing the beginning of the Nmap scan
4. Screenshot of packet details showing Xmas tree flags (FIN, PSH, URG)

