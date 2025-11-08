# Installation Guide for Lab 1

## Status Check
✅ **tcpdump** - Already installed  
❌ **nmap** - Needs installation  
❌ **Wireshark** - Needs installation  

## Install nmap

```bash
brew install nmap
```

## Install Wireshark

**Option 1: Using Homebrew (Recommended)**
```bash
brew install --cask wireshark
```

**Option 2: Download from Official Website**
1. Visit: https://www.wireshark.org/download.html
2. Download the macOS installer
3. Install the .dmg file

**Note:** After installing Wireshark, you may need to allow it to capture packets:
```bash
# Add your user to the access_bpf group (if needed)
sudo dseditgroup -o edit -a $(whoami) -t user access_bpf
```

Or you can run Wireshark with sudo (not recommended for regular use).

## Verify Installation

After installation, verify:
```bash
which nmap
which wireshark
nmap --version
```

## Ready to Start!

Once all tools are installed, follow the `QUICK-START.md` guide.

