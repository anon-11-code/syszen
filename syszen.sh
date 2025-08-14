#!/bin/bash
# ====================================================
# SysZen - Minimalist maintenance & optimization tool
# For Ubuntu/Debian-based Linux servers
# Author: anon
# License: MIT
# ====================================================

echo "=== SysZen: Ubuntu/Debian Maintenance & Optimization ==="

# 1. Update package list
echo "[1/7] Updating package list..."
sudo apt update -y

# 2. Clean unused packages and cache
echo "[2/7] Cleaning unused packages and cache..."
sudo apt -y clean autoclean autoremove --purge

# 3. Trim system logs (keep last 7 days)
echo "[3/7] Trimming system logs..."
sudo journalctl --vacuum-time=7d

# 4. Remove old crash reports
echo "[4/7] Removing crash reports..."
sudo rm -rf /var/crash/*

# 5. Install monitoring & optimization tools
echo "[5/7] Installing monitoring and optimization tools..."
sudo apt -y install htop iotop iftop ncdu multitail tuned unattended-upgrades fail2ban

# 6. Apply latency-optimized performance profile
echo "[6/7] Applying performance tuning..."
sudo tuned-adm profile latency-performance

# 7. Configure automatic security updates
echo "[7/7] Configuring automatic security updates..."
sudo dpkg-reconfigure --priority=low unattended-upgrades

echo "=== SysZen maintenance complete! ==="
echo "Tip: Run SysZen monthly to keep your system lean and fast."
