# 🧹 Ubuntu System Cleaner

Script pembersihan sistem Ubuntu yang lengkap dan aman untuk membersihkan cache, temporary files, dan sampah sistem lainnya.

## ✨ Fitur

Script ini membersihkan **19 jenis sampah** secara otomatis:

### 🌐 Browser & Editor
- ✅ Cache Brave Browser (~500 MB)
- ✅ Cache VS Code (~300 MB)

### 💾 Cache Aplikasi
- ✅ TypeScript, Mesa, Fontconfig cache
- ✅ Thumbnail (semua lokasi)
- ✅ Recycle Bin/Trash

### 📦 Package Managers
- ✅ NPM cache (~600 MB)
- ✅ Composer cache
- ✅ Yarn cache

### 🗑️ System
- ✅ Temporary files (/tmp)
- ✅ APT cache
- ✅ Orphaned packages
- ✅ Removed package configs

### 📝 Logs
- ✅ Journal logs (max 100MB)
- ✅ Application logs
- ✅ Old log archives (>30 hari)

### ⚙️ System Cache
- ✅ Software Catalog cache
- ✅ Man pages cache
- ✅ Snap app cache

### 🔧 Advanced
- ✅ Kernel headers lama (kecuali OEM)
- ✅ Docker build cache (BUKAN containers/volumes)

## 💰 Hasil

- **Hemat disk:** ~1-2 GB per run
- **Partisi:** Root (/) dan Home (/home)
- **Waktu:** 1-2 menit

## 🔒 Keamanan

Script ini **100% AMAN** dan **TIDAK AKAN MENGHAPUS:**
- ✅ MySQL/Database containers & data
- ✅ NPM packages terinstall
- ✅ Browser bookmarks, passwords, history
- ✅ VS Code extensions & settings
- ✅ Kernel aktif & OEM
- ✅ Docker images, volumes, containers

## 📋 Requirements

- Ubuntu 20.04+ atau Linux berbasis Debian
- Akses sudo
- Bash shell

## 🚀 Instalasi

### Method 1: Quick Install (Recommended)

```bash
# Download script
wget https://raw.githubusercontent.com/YOUR_USERNAME/YOUR_REPO/main/clean-system.sh

# Buat executable
chmod +x clean-system.sh

# Pindah ke home directory
mv clean-system.sh ~/clean-system.sh

# Buat alias untuk kemudahan
echo 'alias bersihkan="~/clean-system.sh"' >> ~/.bashrc
source ~/.bashrc
```

### Method 2: Clone Repository

```bash
# Clone repository
git clone https://github.com/YOUR_USERNAME/YOUR_REPO.git
cd YOUR_REPO

# Buat executable
chmod +x clean-system.sh

# Copy ke home directory
cp clean-system.sh ~/clean-system.sh

# Buat alias
echo 'alias bersihkan="~/clean-system.sh"' >> ~/.bashrc
source ~/.bashrc
```

### Method 3: System-Wide Install

```bash
# Install ke system path
sudo cp clean-system.sh /usr/local/bin/bersihkan
sudo chmod +x /usr/local/bin/bersihkan

# Sekarang bisa dipanggil dari mana saja
bersihkan
```

## 💻 Cara Menggunakan

### Opsi 1: Dengan Alias (setelah instalasi)

```bash
bersihkan
```

### Opsi 2: Direct Run

```bash
~/clean-system.sh
```

### Opsi 3: Dengan Bash

```bash
bash ~/clean-system.sh
```

## 📊 Output Example

```
================================================
   Script Pembersihan Sistem Ubuntu
================================================

📊 Status Sebelum Pembersihan:
=== Disk Tersedia ===
Root (/): 7,0G tersedia dari 24G (69% terpakai)
Home (/home): 9,1G tersedia dari 16G (40% terpakai)

=== Aplikasi & Cache ===
Brave Browser: 729M
VS Code: 909M
Cache: 12M
Temp: 2,9M
Logs: 72M

Lanjutkan pembersihan? (y/n): y

🧹 Memulai Pembersihan...

[1/19] Membersihkan cache Brave Browser...
✓ Brave cache dibersihkan
...
[19/19] Membersihkan Docker build cache...
✓ Docker build cache dibersihkan

✅ Pembersihan Selesai!

📊 Status Setelah Pembersihan:
Root (/): 8,5G tersedia dari 24G (63% terpakai)
Home (/home): 10,0G tersedia dari 16G (37% terpakai)

Sistem Anda sudah bersih!
```

## ⏰ Rekomendasi Penggunaan

- **Mingguan:** Untuk pengguna yang aktif develop
- **Bulanan:** Untuk penggunaan normal
- **Setelah install banyak package:** Untuk membersihkan cache baru

## ❓ FAQ

### Apakah script ini aman?
Ya, 100% aman. Script hanya membersihkan cache dan temporary files yang bisa di-regenerate otomatis.

### Apakah data saya akan hilang?
Tidak. Script tidak menyentuh data penting seperti documents, database, atau konfigurasi aplikasi.

### Apakah perlu sudo?
Ya, untuk beberapa operasi seperti membersihkan system cache dan journal logs.

### Apakah bisa di Ubuntu derivatives?
Ya, bisa di Linux Mint, Pop!_OS, Elementary OS, dan distro berbasis Ubuntu lainnya.

### Apakah memakan resource saat idle?
Tidak. Script hanya jalan saat Anda jalankan manual. Tidak ada background process.

## 🤝 Contributing

Kontribusi selalu diterima! Silakan:

1. Fork repository ini
2. Buat branch baru (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add some AmazingFeature'`)
4. Push ke branch (`git push origin feature/AmazingFeature`)
5. Buat Pull Request

## 📝 License

MIT License - Silakan digunakan, dimodifikasi, dan dibagikan secara bebas.

## 👨‍💻 Author

Created with ❤️ for Ubuntu community

## 🙏 Credits

Terima kasih kepada komunitas open source dan semua kontributor.

## ⚠️ Disclaimer

Script ini telah ditest dengan baik, namun gunakan dengan tanggung jawab sendiri. Selalu backup data penting Anda sebelum menjalankan script.

---

**Star ⭐ repository ini jika script ini membantu Anda!**
