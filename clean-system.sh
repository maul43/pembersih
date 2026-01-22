#!/bin/bash

# Script Pembersihan Sistem Ubuntu
# Dibuat untuk membersihkan cache dan sampah sistem secara intensif

echo "================================================"
echo "   Script Pembersihan Sistem Ubuntu"
echo "================================================"
echo ""

# Warna untuk output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Fungsi untuk menampilkan ukuran
get_size() {
    du -sh "$1" 2>/dev/null | cut -f1
}

# Menampilkan status awal
echo -e "${YELLOW}📊 Status Sebelum Pembersihan:${NC}"
echo "=== Disk Tersedia ==="
echo "Root (/): $(df -h / | tail -1 | awk '{print $4}') tersedia dari $(df -h / | tail -1 | awk '{print $2}') ($(df -h / | tail -1 | awk '{print $5}') terpakai)"
echo "Home (/home): $(df -h /home | tail -1 | awk '{print $4}') tersedia dari $(df -h /home | tail -1 | awk '{print $2}') ($(df -h /home | tail -1 | awk '{print $5}') terpakai)"
echo ""
echo "=== Aplikasi & Cache ==="
echo "Brave Browser: $(get_size ~/.config/BraveSoftware/Brave-Browser)"
echo "VS Code: $(get_size ~/.config/Code)"
echo "Cache: $(get_size ~/.cache)"
echo "Temp: $(get_size /tmp)"
echo "Logs: $(journalctl --disk-usage 2>/dev/null | awk '{print $NF}')"
echo ""

read -p "Lanjutkan pembersihan? (y/n): " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Pembersihan dibatalkan."
    exit 0
fi

echo ""
echo -e "${GREEN}🧹 Memulai Pembersihan...${NC}"
echo ""

# 1. Membersihkan Cache Brave Browser
echo -e "${YELLOW}[1/8]${NC} Membersihkan cache Brave Browser..."
rm -rf ~/.config/BraveSoftware/Brave-Browser/*/Service\ Worker/CacheStorage \
       ~/.config/BraveSoftware/Brave-Browser/*/Service\ Worker/ScriptCache \
       ~/.config/BraveSoftware/Brave-Browser/*/GPUCache \
       ~/.config/BraveSoftware/Brave-Browser/component_crx_cache \
       ~/.config/BraveSoftware/Brave-Browser/GrShaderCache \
       ~/.config/BraveSoftware/Brave-Browser/ShaderCache \
       ~/.config/BraveSoftware/Brave-Browser/*/Shared\ Dictionary/cache 2>/dev/null
echo "✓ Brave cache dibersihkan"

# 2. Membersihkan Cache VS Code
echo -e "${YELLOW}[2/8]${NC} Membersihkan cache VS Code..."
rm -rf ~/.config/Code/Cache \
       ~/.config/Code/GPUCache \
       ~/.config/Code/DawnWebGPUCache \
       ~/.config/Code/DawnGraphiteCache \
       ~/.config/Code/WebStorage/*/CacheStorage 2>/dev/null
echo "✓ VS Code cache dibersihkan"

# 3. Membersihkan Cache Aplikasi
echo -e "${YELLOW}[3/15]${NC} Membersihkan cache aplikasi..."
rm -rf ~/.cache/typescript \
       ~/.cache/BraveSoftware \
       ~/.cache/mesa_shader_cache \
       ~/.cache/fontconfig \
       ~/.cache/gnome-desktop-thumbnailer \
       ~/.cache/Microsoft \
       ~/.cache/flatpak \
       ~/.cache/composer 2>/dev/null
echo "✓ Cache aplikasi dibersihkan"

# 4. Membersihkan Thumbnail
echo -e "${YELLOW}[4/15]${NC} Membersihkan thumbnail cache..."
rm -rf ~/.cache/thumbnails \
       ~/.thumbnails \
       ~/.local/share/thumbnails 2>/dev/null
echo "✓ Thumbnail cache dibersihkan"

# 5. Membersihkan Recycle Bin
echo -e "${YELLOW}[5/15]${NC} Membersihkan Recycle Bin..."
rm -rf ~/.local/share/Trash/files/* \
       ~/.local/share/Trash/info/* 2>/dev/null
echo "✓ Recycle Bin dikosongkan"

# 6. Membersihkan NPM Cache
echo -e "${YELLOW}[6/15]${NC} Membersihkan NPM cache..."
if command -v npm &> /dev/null; then
    npm cache clean --force 2>/dev/null
    echo "✓ NPM cache dibersihkan"
else
    echo "✓ NPM tidak terinstall"
fi

# 7. Membersihkan Composer Cache
echo -e "${YELLOW}[7/15]${NC} Membersihkan Composer cache..."
if command -v composer &> /dev/null; then
    composer clear-cache 2>/dev/null
    echo "✓ Composer cache dibersihkan"
else
    echo "✓ Composer tidak terinstall"
fi

# 8. Membersihkan Yarn Cache
echo -e "${YELLOW}[8/15]${NC} Membersihkan Yarn cache..."
if command -v yarn &> /dev/null; then
    yarn cache clean 2>/dev/null
    echo "✓ Yarn cache dibersihkan"
else
    echo "✓ Yarn tidak terinstall"
fi

# 9. Membersihkan Temporary Files
echo -e "${YELLOW}[9/15]${NC} Membersihkan temporary files..."
sudo rm -rf /tmp/* /tmp/.* 2>/dev/null
echo "✓ Temporary files dibersihkan"

# 10. Membersihkan APT Cache
echo -e "${YELLOW}[10/15]${NC} Membersihkan APT cache..."
sudo apt clean 2>/dev/null
sudo apt autoclean 2>/dev/null
echo "✓ APT cache dibersihkan"

# 11. Membersihkan Orphaned Packages
echo -e "${YELLOW}[11/15]${NC} Membersihkan orphaned packages..."
sudo apt autoremove --purge -y 2>/dev/null
echo "✓ Orphaned packages dibersihkan"

# 12. Membersihkan Removed Package Configs
echo -e "${YELLOW}[12/15]${NC} Membersihkan config packages yang sudah dihapus..."
REMOVED_CONFIGS=$(dpkg -l | grep '^rc' | awk '{print $2}')
if [ ! -z "$REMOVED_CONFIGS" ]; then
    sudo apt purge $REMOVED_CONFIGS -y 2>/dev/null
    echo "✓ Config packages dibersihkan"
else
    echo "✓ Tidak ada config package yang tersisa"
fi

# 13. Membersihkan Journal Logs
echo -e "${YELLOW}[13/18]${NC} Membersihkan journal logs..."
sudo journalctl --vacuum-size=100M 2>/dev/null
echo "✓ Journal logs dibersihkan"

# 13.5 Membersihkan Application Logs
echo -e "${YELLOW}[14/18]${NC} Membersihkan application logs..."
find ~/.config/Code/logs -type f -mtime +7 -delete 2>/dev/null
find ~/.config/BraveSoftware/Brave-Browser/*/LOG* -type f -delete 2>/dev/null
echo "✓ Application logs dibersihkan"

# 14. Membersihkan Old Log Archives
echo -e "${YELLOW}[15/18]${NC} Membersihkan old log archives..."
sudo find /var/log -name "*.gz" -type f -mtime +30 -delete 2>/dev/null
sudo find /var/log -name "*.old" -type f -mtime +30 -delete 2>/dev/null
echo "✓ Old log archives dibersihkan"

# 15. Membersihkan System Cache
echo -e "${YELLOW}[16/19]${NC} Membersihkan system cache..."
sudo rm -rf /var/cache/swcatalog/* 2>/dev/null
sudo rm -rf /var/cache/man/* 2>/dev/null
sudo rm -rf /var/cache/fontconfig/* 2>/dev/null
echo "✓ System cache dibersihkan"

# 16. Membersihkan Snap App Cache
echo -e "${YELLOW}[17/19]${NC} Membersihkan snap app cache..."
rm -rf ~/snap/*/common/.cache/* 2>/dev/null
echo "✓ Snap app cache dibersihkan"

# 14. Membersihkan Kernel Headers Lama
echo -e "${YELLOW}[18/19]${NC} Membersihkan kernel headers lama..."
CURRENT_KERNEL=$(uname -r | sed 's/-generic//')
OLD_HEADERS=$(dpkg -l | grep '^ii' | grep 'linux-headers-' | awk '{print $2}' | grep -v "$CURRENT_KERNEL" | grep -v "oem" | grep -v "generic-hwe")
if [ ! -z "$OLD_HEADERS" ]; then
    sudo apt remove --purge $OLD_HEADERS -y >/dev/null 2>&1
    echo "✓ Kernel headers lama dibersihkan"
else
    echo "✓ Tidak ada kernel headers lama"
fi

# 15. Membersihkan Docker Build Cache
echo -e "${YELLOW}[19/19]${NC} Membersihkan Docker build cache..."
if command -v docker &> /dev/null; then
    docker builder prune -f 2>/dev/null
    echo "✓ Docker build cache dibersihkan (volumes & containers AMAN)"
else
    echo "✓ Docker tidak terinstall"
fi

# Membersihkan Folder Kosong
find ~/.local/share ~/.config -type d -empty -delete 2>/dev/null

echo ""
echo -e "${GREEN}✅ Pembersihan Selesai!${NC}"
echo ""

# Menampilkan status akhir
echo -e "${YELLOW}📊 Status Setelah Pembersihan:${NC}"
echo "=== Disk Tersedia ==="
echo "Root (/): $(df -h / | tail -1 | awk '{print $4}') tersedia dari $(df -h / | tail -1 | awk '{print $2}') ($(df -h / | tail -1 | awk '{print $5}') terpakai)"
echo "Home (/home): $(df -h /home | tail -1 | awk '{print $4}') tersedia dari $(df -h /home | tail -1 | awk '{print $2}') ($(df -h /home | tail -1 | awk '{print $5}') terpakai)"
echo ""
echo "=== Aplikasi & Cache ==="
echo "Brave Browser: $(get_size ~/.config/BraveSoftware/Brave-Browser)"
echo "VS Code: $(get_size ~/.config/Code)"
echo "Cache: $(get_size ~/.cache)"
echo "Temp: $(get_size /tmp)"
echo "Logs: $(journalctl --disk-usage 2>/dev/null | awk '{print $NF}')"
echo ""
echo -e "${GREEN}Sistem Anda sudah bersih!${NC}"
