#!/bin/bash
# Simple web server setup

set -e # Stop on error
echo "[INFO] Updating system..."
sudo apt-get update && sudo apt-get upgrade -y

echo "[INFO] Installing nginx..."
sudo apt install -y nginx

echo "[INFO] Creating a custom web page..."
echo "<h1>Hello, World. Nikola's custom web page!</h1>" | sudo tee /var/www/html/index.html

echo "[INFO] Restarting nginx..."
sudo systemctl restart nginx
sudo systemctl enable nginx

echo "[INFO] Done, open the webpage in your broswer at http://localhost:8080" 
