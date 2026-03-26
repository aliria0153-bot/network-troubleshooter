#!/usr/bin/env bash

echo "===== Network Troubleshooter ====="
echo

# Check if argument provided
if [ -z "$1" ]; then
    echo "Usage: ./network_troubleshooter.sh <domain>"
    exit 1
fi

DOMAIN=$1

echo "Target: $DOMAIN"
echo

# DNS lookup
echo "[1] DNS Lookup (dig):"
dig +short $DOMAIN
echo

# Ping test
echo "[2] Connectivity Test (ping):"
ping -c 3 $DOMAIN 2>/dev/null
echo

# HTTP request
echo "[3] HTTP Response (curl):"
curl -I $DOMAIN 2>/dev/null | head -n 5
echo

# TCP connections
echo "[4] Active TCP Connections (ss):"
ss -t | tail -n +2 | wc -l
echo

echo "===== Done ====="
