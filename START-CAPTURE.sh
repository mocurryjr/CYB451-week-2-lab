#!/bin/bash
# Start packet capture for Lab 1
# Run this command in a terminal and keep it running

echo "Starting packet capture on interface en0..."
echo "This will save to Lab1.pcap in your home directory"
echo ""
echo "Press Ctrl+C to stop the capture after you complete the nmap scan"
echo ""
echo "Command to run:"
echo "sudo tcpdump -i en0 -w ~/Lab1.pcap"
echo ""
echo "After running the command above, proceed to the next steps:"
echo "1. Open a web browser and visit 3-4 different websites"
echo "2. Then run the nmap scan (see RUN-SCAN.sh)"
echo "3. After nmap completes, press Ctrl+C to stop tcpdump"

