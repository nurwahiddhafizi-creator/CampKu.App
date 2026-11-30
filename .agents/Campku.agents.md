# Campku - Agen & Spesifikasi Aplikasi Penyewaan Alat Camping Digital

## 1. Ringkasan Proyek
- **Nama Aplikasi**: Campku
- **Deskripsi**: Platform transaksi penyewaan alat camping dan petualangan digital modern yang memudahkan pendaki/pecinta alam untuk menyewa perlengkapan outdoor secara cepat, transparan, dan terpercaya.
- **Target Pengguna**: Pendaki gunung, solo camper, keluarga, dan komunitas outdoor enthusiast.

---

## 2. Identitas Visual & Desain UI
- **Tema Utama**: *Forest Green & Outdoor Nature*
- **Palet Warna**:
  - **Primary (Hijau Forest)**: `#1E3F20` / `#2D5A27`
  - **Secondary (Forest Accent / Moss)**: `#3E7B3E` / `#4E8A56`
  - **Background**: `#F4F7F4` (Light Nature Off-White) / `#0F2010` (Dark Mode Forest)
  - **Surface & Cards**: `#FFFFFF` dengan shadow lembut bernuansa natural
  - **Accent / Alert (Earth / Sunset)**: `#D97706` (Wood/Amber), `#E76F51` (Coral Sunset)
  - **Text**: Primary `#1B2A1B`, Secondary `#5A6B5C`
- **Gaya Tampilan**: Bersih, modern, berbasis kartu (*card-based UI*), icon outdoor yang intuitif, serta tipografi yang jelas dan mudah dibaca di layar mobile.

---

## 3. Data Akun & Pengguna Default
- **Nama Pengguna / Akun**: **Nur Wahid Hafizi**
- **Role**: Penyewa Terverifikasi (Campku Explorer Member)
- **Email / Kontak**: `nurwahid.hafizi@example.com`
- **Poin Loyalitas**: 450 CampPoin
- **Status Akun**: Terverifikasi (KTP / Identitas Penyewaan Aktif)

---

## 4. Modul & Halaman Utama

### A. Halaman Dashboard (Beranda)
1. **Header & Sapaan Pengguna**:
   - Menampilkan sapaan personal: *"Halo, Nur Wahid Hafizi! Siap berpetualang?"*
   - Lokasi sewa terdekat (misal: *Store Campku - Cabang Utama*)
   - Notifikasi & keranjang sewa.
2. **Ringkasan Status Sewa**:
   - Widget info sewa aktif (misal: *1 Paket Camping sedang berjalan / siap diambil*).
3. **Banner Promo & Event**:
   - *"Promo Liburan Alam: Diskon 20% Paket Tenda Dome"*
   - *"Tips & Checklist Mendaki Aman Musim Hujan"*
4. **Kategori Perlengkapan Camping**:
   - ⛺ **Tenda & Shelter** (Dome 2P, 4P, Tarp Tent, Flysheet)
   - 🎒 **Carrier & Tas** (Carrier 40L, 60L, Daypack)
   - 🛏️ **Sleeping Gear** (Sleeping Bag polar/bulu angsa, Matras angin, Hammock)
   - 🍳 **Cooking Set & Kompor** (Nesting, kompor portable, gas kaleng, cutlery)
   - 💡 **Penerangan & Elektronik** (Headlamp, lentera tenda, powerbank solar)
   - 🥾 **Footwear & Aksesoris** (Trekking pole, sarung tangan, gaiter)
5. **Daftar Alat Populer & Rekomendasi**:
   - Card produk dengan foto, spesifikasi singkat, rating, kapasitas, dan harga sewa per hari (contoh: `Rp 45.000 / hari`).

---

### B. Halaman Pemesanan & Transaksi
1. **Penyewaan Aktif**:
   - Nomor Booking / Rental ID
   - Periode Sewa (Tanggal Mulai s/d Tanggal Pengembalian)
   - Penghitung Waktu Durasi Sewa
   - Kode QR untuk pengambilan & pengembalian di rental point.
2. **Kalkulator & Form Pemesanan**:
   - Pemilihan tanggal sewa (Date Range Picker)
   - Durasi (hari/malam)
   - Opsi asuransi alat (anti-rusak ringan)
   - Pilihan metode pengantaran: *Ambil di Toko* atau *Antar ke Alamat / Basecamp*
3. **Rincian Biaya Transaksi**:
   - Subtotal biaya sewa
   - Uang jaminan / deposit alat
   - Biaya layanan & promo diskon
   - Metode pembayaran: QRIS, Transfer Bank, E-Wallet
4. **Riwayat Pemesanan**:
   - Tab riwayat: *Selesai*, *Dibatalkan*, *Menunggu Pembayaran*.

---

### C. Halaman Akun & Profil
1. **Kartu Profil**:
   - Avatar pengguna dan nama **Nur Wahid Hafizi**.
   - Badge keanggotaan (*Silver Explorer*).
2. **Tools Pendukung Akun**:
   - **Data Identitas (KYC)**: Status verifikasi KTP/SIM untuk jaminan sewa tanpa deposit tunai tinggi.
   - **Checklist Perlengkapan Personal**: Fitur catatan barang bawaan gunung (packing list).
   - **Alamat Tersimpan**: Alamat rumah dan opsi basecamp favorit.
   - **Metode Pembayaran Tersimpan**: Manajemen e-wallet/rekening.
   - **Pusat Bantuan & CS**: Chat bantuan langsung untuk klaim kendala alat di lapangan.
   - **Pengaturan & Logout**.

---

## 5. Tools & Fitur Pendukung Lainnya
- **Filter Cepat**: Filter berdasarkan kapasitas orang (1-2, 3-4, 5+ orang), berat barang, dan rentang harga sewa.
- **Scan QR Pengembalian**: Memudahkan verifikasi kondisi fisik alat saat serah terima.
- **Status Inspeksi Alat**: Indikator kondisi alat (*Sangat Baik / Baru / Layak Pakai*).

---

## 6. Rencana Struktur Implementasi Flutter (Referensi Teknis)
```text
lib/
├── main.dart
├── core/
│   ├── constants/
│   │   ├── colors.dart         # Forest Green palette (#1E3F20, dll)
│   │   └── strings.dart
│   └── theme/
│       └── app_theme.dart
├── models/
│   ├── equipment.dart
│   ├── rental_order.dart
│   └── user_profile.dart       # Nur Wahid Hafizi
├── screens/
│   ├── dashboard/
│   │   ├── dashboard_screen.dart
│   │   └── widgets/
│   ├── booking/
│   │   ├── booking_screen.dart
│   │   └── order_history_screen.dart
│   ├── account/
│   │   └── account_screen.dart
│   └── main_navigation.dart    # BottomNavigationBar (Dashboard, Pemesanan, Akun)
└── widgets/
    ├── equipment_card.dart
    └── custom_button.dart
```

