# MikasaLinuxAndroid

**MikasaLinuxAndroid** adalah modul Magisk systemless yang memungkinkan Anda menginstal dan menjalankan distribusi Linux lengkap melalui chroot di perangkat Android yang sudah di-root. Dibuat dengan semangat open-source, modul ini memberikan pengalaman Linux penuh (seperti Ubuntu, Debian, Arch, dll.) dengan fitur canggih dan fleksibel langsung di perangkat Anda.

**Author**: anothernop  
**Version**: 1.0  
**Version Code**: 100  
**License**: GPLv3

---

## Fitur Utama

MikasaLinuxAndroid dirancang untuk memberikan pengalaman Linux terbaik di Android dengan fitur-fitur berikut:

- **Multi-Distro Support**: Pilih dari berbagai distribusi Linux populer:
  - Ubuntu
  - Debian
  - Arch Linux
  - Fedora
  - Kali Linux
  - Manjaro
  - Parrot Security
  - Alpine
  - openSUSE
  - Void Linux
  - Gentoo
- **Full Rootfs**: Menggunakan root filesystem lengkap dari mirror resmi distro untuk pengalaman Linux otentik, bukan versi minimal.
- **Perintah Intuitif**:
  - `list`: Lihat daftar distro yang didukung atau sudah terinstal.
  - `download <distro>`: Unduh rootfs distro dari mirror resmi (atau URL kustom).
  - `install <distro>`: Instal distro ke lingkungan chroot.
  - `login <distro>`: Masuk ke shell interaktif di chroot.
  - `command <distro> "cmd"`: Jalankan perintah di dalam chroot tanpa login.
  - `backup <distro>`: Cadangkan distro ke file tar.gz.
  - `restore <distro>`: Pulihkan distro dari cadangan.
  - `remove <distro>`: Hapus distro dengan aman.
  - `mount/unmount`: Kelola bind mounts untuk chroot.
  - `android-bind/fix-suid/ram-bind`: Aktifkan/nonaktifkan fitur seperti bind direktori Android, perbaikan setuid, atau optimasi RAM.
- **Systemless via Magisk**: Berjalan tanpa mengubah partisi sistem, mendukung pembaruan OTA dan keamanan Android.
- **Internet di Chroot**: Otomatis mengatur `resolv.conf` untuk akses internet di dalam chroot.
- **Fleksibel dan Extensible**: Tambahkan distro baru dengan mudah dengan mengedit URL rootfs di script.
- **Backup dan Restore**: Simpan dan pulihkan lingkungan chroot untuk portabilitas atau keamanan.
- **Optimasi Performa**:
  - Opsi `ram-bind` untuk mount ke RAM (meningkatkan kecepatan).
  - Bind direktori Android seperti `/system` dan `/data` untuk integrasi lebih baik.
- **Kompatibilitas**: Mendukung arsitektur arm64/armhf (pastikan rootfs sesuai dengan perangkat Anda).

---

## Cara Penggunaan

1. **Prasyarat**:
   - Perangkat Android yang sudah di-root dengan **Magisk v21.0+**.
   - Modul Magisk **BusyBox NDK** (dari osm0sis) terinstal.
   - Koneksi internet untuk mengunduh rootfs.
   - Terminal emulator (misalnya Termux).

2. **Instalasi**:
   - Unduh file ZIP modul dari [rilis terbaru](#) (atau buat sendiri dari sumber).
   - Buka aplikasi Magisk, masuk ke tab *Modules*, pilih *Install from storage*, lalu pilih file ZIP.
   - Reboot perangkat setelah instalasi.

3. **Perintah Dasar**:
   Buka terminal, ketik `su` untuk akses root, lalu gunakan perintah berikut:
   ```bash
   # Lihat daftar distro
   mikasalinux list
   # Unduh rootfs Ubuntu
   mikasalinux download ubuntu
   # Instal Ubuntu
   mikasalinux install ubuntu
   # Masuk ke shell Ubuntu
   mikasalinux login ubuntu
   # Jalankan perintah di Ubuntu
   mikasalinux command ubuntu "apt update"
   # Cadangkan Ubuntu
   mikasalinux backup ubuntu
   # Hapus Ubuntu
   mikasalinux remove ubuntu

Credits
MikasaLinuxAndroid adalah hasil dari inspirasi dan dukungan komunitas open-source. Kami ingin mengucapkan terima kasih kepada:
chroot-distro: Proyek open-source yang menjadi inspirasi utama untuk struktur chroot dan fungsionalitas multi-distro. (https://github.com/chroot-distro)
osm0sis: Pengembang modul BusyBox NDK, dependensi kunci untuk menjalankan perintah kompleks di lingkungan Android. (https://github.com/osm0sis/android-busybox-ndk)
topjohnwu: Pencipta Magisk, framework systemless rooting yang memungkinkan modul ini berjalan tanpa mengubah partisi sistem. (https://github.com/topjohnwu/Magisk)
Komunitas Linux: Penyedia mirror resmi untuk distribusi seperti:
Ubuntu: Canonical Ltd. (https://cdimage.ubuntu.com)
Debian: Debian Project (https://deb.debian.org)
Arch Linux ARM: Komunitas Arch Linux ARM (https://mirror.archlinuxarm.org)
Fedora: Fedora Project (https://download.fedoraproject.org)
Kali Linux: Offensive Security (https://http.kali.org)
Dan lainnya (Manjaro, Parrot, Alpine, openSUSE, Void, Gentoo).
