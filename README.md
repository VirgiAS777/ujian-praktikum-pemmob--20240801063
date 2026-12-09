<div align="center">

# 📚 Book Catalog App — Ujian Praktikum Pemrograman Mobile

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white) ![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white) ![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20Web-3DDC84?style=for-the-badge&logo=android&logoColor=white) ![Theme](https://img.shields.io/badge/Theme-Teal%20(NIM%20Ganjil)-008080?style=for-the-badge)

Aplikasi manajemen katalog buku berbasis **Flutter** dengan integrasi **REST API**, penyimpanan lokal persisten (`books.json`), **Location-Based Services (GPS/LBS)**, **Dark Mode**, serta **Lokalisasi Dwibahasa (`EN` / `ID`)**.

</div>

---

## 👤 Identitas Mahasiswa

| Keterangan | Detail |
| :--- | :--- |
| **Nama Lengkap** | Virgi Al Farizky Saputra |
| **NIM** | `20240801063` |
| **Kategori Ketentuan** | **NIM Ganjil** (Tema Teal • Default Bahasa Inggris • Layout `ListView`) |
| **GitHub** | [@VirgiAS777](https://github.com/VirgiAS777) |
| **Repository** | [ujian-praktikum-pemmob--20240801063-](https://github.com/VirgiAS777/ujian-praktikum-pemmob--20240801063-.git) |

---

## ✨ Fitur & Spesifikasi Teknis

- **Splash / Onboarding Screen:** Menampilkan identitas mahasiswa, kategori NIM Ganjil, dan tombol masuk ke aplikasi utama.
- **Katalog Buku (`ListView` & CRUD):** Menampilkan daftar buku lengkap dengan status baca (*Read* / *Not Read*), tambah buku baru, hapus buku, serta pergantian **Light Mode & Dark Mode**.
- **Tambah Buku + LBS (GPS) & REST API:** Mengambil koordinat lokasi perangkat (`Latitude` & `Longitude`) secara real-time saat menambahkan buku dan menyinkronkannya ke REST API.
- **Halaman Detail Buku:** Menampilkan informasi judul, penulis, koordinat lokasi penambahan buku, dan tombol pengubah status baca.
- **Ringkasan & Lokalisasi (`EN` / `ID`):** Menampilkan statistik total buku, buku sudah dibaca, dan belum dibaca, dilengkapi switcher bahasa Inggris dan Indonesia secara dinamis.
- **Persistensi Data (`path_provider`):** Menyimpan seluruh data katalog secara persisten ke file lokal `books.json` serta sinkronisasi awal otomatis dari API jika penyimpanan lokal masih kosong.
- **Automated Testing (`flutter test`):** Pengujian unit dan widget untuk memastikan stabilitas logika model dan tampilan antarmuka.

---

## 🧪 Bukti Pengujian (`flutter test`)

> **[POSISI SCREENSHOT 0 - BUKTI FLUTTER TEST]**

<img width="818" height="100" alt="WhatsApp Image 2026-12-09 at 10 12 49" src="https://github.com/user-attachments/assets/154458cb-ef0e-4530-b371-20c1ad1646e7" />


---

## 📸 Dokumentasi Screenshot Aplikasi

> **Panduan Edit:** Simpan semua file gambar Anda ke dalam folder `screenshots/`, lalu sesuaikan nama file di dalam `src="..."` di bawah ini jika berbeda.

### 1. Halaman Splash / Onboarding
> **[POSISI SCREENSHOT 1 - HALAMAN SPLASH]**

<p align="center"><<img width="630" height="907" alt="WhatsApp Image 2026-12-09 at 09 40 51" src="https://github.com/user-attachments/assets/1fd393e1-97b8-40ec-9957-8ebed050b9df" />
></p>

---

### 2. Halaman Utama Katalog Buku (Light Mode & Dark Mode)
> **[POSISI SCREENSHOT 2A (LIGHT MODE) & 2B (DARK MODE)]**

| ☀️ Light Mode | 🌙 Dark Mode |
| :---: | :---: |
| <img src="screenshots/2_catalog_light.png" alt="Catalog Light Mode" width="320"/> | <img src="screenshots/2_catalog_dark.png" alt="Catalog Dark Mode" width="320"/> |

---

### 3. Halaman Tambah Buku (Form + Koordinat Lokasi LBS)
> **[POSISI SCREENSHOT 3 - HALAMAN ADD BOOK + GPS]**

<p align="center"><img src="screenshots/3_add_book.png" alt="Add Book Screen" width="320"/></p>

---

### 4. Halaman Detail Buku & Perubahan Status Baca
> **[POSISI SCREENSHOT 4 - HALAMAN DETAIL BUKU]**

<p align="center"><img src="screenshots/4_detail.png" alt="Detail Book Screen" width="320"/></p>

---

### 5. Halaman Ringkasan & Pengaturan Bahasa (EN & ID)
> **[POSISI SCREENSHOT 5A (BAHASA INGGRIS) & 5B (BAHASA INDONESIA)]**

| 🇬🇧 Bahasa Inggris (`EN`) | 🇮🇩 Bahasa Indonesia (`ID`) |
| :---: | :---: |
| <img src="screenshots/5_summary_en.png" alt="Summary English" width="320"/> | <img src="screenshots/5_summary_id.png" alt="Summary Indonesia" width="320"/> |

---

## 📦 File Release APK

File instalasi aplikasi Android (`.apk`) dapat diunduh langsung pada folder release repositori ini:

👉 **[Download `app-release.apk`](release/app-release.apk)**

---

## 🚀 Cara Menjalankan Proyek Secara Lokal

```bash
git clone https://github.com/VirgiAS777/ujian-praktikum-pemmob--20240801063-.git
cd ujian-praktikum-pemmob--20240801063-
flutter pub get
flutter test
flutter run
```
