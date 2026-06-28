#!/bin/bash
echo "🔧 PEMULIHAN OTOMATIS WINGS — PTERODACTYL"
echo "=========================================="

# Hentikan dulu kalau masih nyala
systemctl stop wings 2>/dev/null

# 🧹 Bersihkan konfigurasi & folder yang rusak/salah
echo "🧹 Bersihkan sisa berkas lama..."
rm -rf /etc/pterodactyl /var/log/pterodactyl /var/lib/pterodactyl/*

# 📂 Buat ulang struktur + izin BENAR
echo "📌 Buat ulang direktori & atur kepemilikan..."
mkdir -p /etc/pterodactyl /var/lib/pterodactyl /var/log/pterodactyl
useradd -m -d /var/lib/pterodactyl -s /bin/bash pterodactyl 2>/dev/null
chown -R pterodactyl:pterodactyl /etc/pterodactyl /var/lib/pterodactyl /var/log/pterodactyl
chmod -R 755 /etc/pterodactyl /var/lib/pterodactyl /var/log/pterodactyl

# 🔄 Muat ulang konfigurasi sistem
systemctl daemon-reload

echo ""
echo "✅ SIAP DIPASANG ULANG — LANGKAH SELANJUTNYA:"
echo "👉 Masuk PANEL > Nodes > [Nama Node] > Auto‑Deploy"
echo "👉 Salin SEMUA perintah panjangnya, tempel & jalankan di sini"
echo "👉 Setelah selesai, jalankan:"
echo "   systemctl start wings && systemctl enable wings && systemctl status wings"
echo ""
echo "📌 Jika tulisan: active (running) → BERHASIL ✅"
