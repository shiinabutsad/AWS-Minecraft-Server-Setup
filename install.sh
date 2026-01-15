#!/bin/bash
# ---------------------------------------------------------
# AWS Ubuntu Sunucusu İçin Minecraft Kurulum Scripti
# Yazar: Akin Cenikli
# Açıklama: Swap alanı oluşturur, Java kurar ve portları ayarlar.
# ---------------------------------------------------------

echo "🛠️ Sistem Güncellemeleri Yapılıyor..."
sudo apt update && sudo apt upgrade -y

echo "☕ Java (OpenJDK 17) Kuruluyor..."
sudo apt install openjdk-17-jre-headless -y

echo "💾 RAM Yetmezliği İçin Swap (Sanal Bellek) Açılıyor..."
sudo fallocate -l 2G /swapfile
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile
echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab

echo "✅ Kurulum Tamamlandı! Sunucu dosyasını indirip başlatabilirsin."
