# kali-linux-mobile
Custom Kali Linux metapackage for OPPO A18 (CPH2591)

## Overview
This is a lightweight **Kali Linux metapackage** designed for ARM-based Android devices (via Kali NetHunter).  
It installs only the essential penetration testing and reverse engineering tools optimized for limited hardware.

## Included Tools
- **Networking:** nmap, netcat-traditional, tcpdump
- **Exploitation:** hydra, metasploit-framework, sqlmap
- **Reverse engineering:** apktool
- **Password cracking:** john

*(You can modify `DEBIAN/control` to add or remove tools.)*

## Building the Package
1. Make sure you have `dpkg-dev` installed inside your Kali chroot or NetHunter:
   ```bash
   sudo apt update
   sudo apt install dpkg-dev
cd ~/kali-linux-mobile
dpkg-deb --build kali-linux-mobile

#ok

