**Sistem Pengaduan Sarana Prasarana Sekolah (Mobile App - Sisi Pengguna)**  

Aplikasi mobile ini memungkinkan seluruh warga sekolah (siswa, guru, dan staf) untuk melaporkan kerusakan atau masalah pada sarana dan prasarana sekolah secara cepat dan efisien. Dibangun dengan **Flutter (Dart)** untuk frontend dan **Laravel PHP** sebagai backend yang menyediakan API terstruktur, aplikasi ini memberikan pengalaman yang responsif, intuitif, dan real-time dalam menangani pengaduan.  

---

### **Fitur Utama Pengguna:**  
1. **Login & Autentikasi**  
   - Login dengan username yang terdaftar.  
   - Token-based authentication untuk keamanan akses.  

2. **Pelaporan Kerusakan**  
   - Formulir pengaduan dengan kategori sarana/prasarana (misal: meja, kursi, AC, listrik, toilet, dll).  
   - Upload foto pendukung dari kamera atau galeri.  
   - Deskripsi detail kerusakan dan lokasi spesifik.  

3. **Pelacakan Status Pengaduan**  
   - Status real-time: *Dikirim, Diproses, Selesai, Ditolak*.  
   - Notifikasi otomatis saat status berubah.  

4. **Riwayat Pengaduan**  
   - Daftar semua laporan yang pernah dibuat dengan filter berdasarkan status atau tanggal.  
   - Detail lengkap setiap laporan termasuk tanggapan dari tim maintenance.  

5. **Notifikasi Push**  
   - Pemberitahuan tentang perkembangan pengaduan.  
   - Informasi penting dari admin sekolah.  

6. **Profil Pengguna**  
   - Edit data profil dan foto.  
   - Lihat statistik pengaduan (total laporan, selesai, dalam proses).
  
7. **Edukasi menjaga Sarpras**
   - User dapat membaca tata cara merawat Sarana dan Prasarana yang ada.

---

### **Teknologi yang Digunakan:**  
- **Backend:** Laravel 10+ dengan RESTful API, Sanctum untuk autentikasi, dan MySQL database.  
- **Frontend:** Flutter 3.x, dengan state management (Provider/Bloc), dan package http untuk konsumsi API.  

---

### **Keunggulan Sistem:**  
✅ **Cepat & Mudah** – Laporkan kerusakan hanya dalam beberapa langkah.  
✅ **Transparan** – Pantau perkembangan pengaduan dari awal hingga selesai.  
✅ **Responsif** – Antarmuka mobile yang ramah pengguna (UI/UX modern).  
✅ **Terintegrasi** – Backend Laravel memastikan data tersimpan aman dan terkelola dengan baik.  

Aplikasi ini mendukung efisiensi perawatan sarana sekolah sekaligus melibatkan partisipasi aktif seluruh warga sekolah dalam menjaga fasilitas bersama.  

--- 

**Catatan:**  
- Sistem ini dikhususkan untuk sisi pengguna (user).  
- Admin/staf maintenance memiliki aplikasi atau dashboard terpisah untuk mengelola pengaduan.  
- API dari Laravel menangani semua logika bisnis, autentikasi, dan manajemen data.
