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



<img width="818" height="100" alt="WhatsApp Image 2026-12-09 at 10 12 49" src="https://github.com/user-attachments/assets/154458cb-ef0e-4530-b371-20c1ad1646e7" />


---

## 📸 Dokumentasi Screenshot Aplikasi

> **Panduan Edit:** Simpan semua file gambar Anda ke dalam folder `screenshots/`, lalu sesuaikan nama file di dalam `src="..."` di bawah ini jika berbeda.

### 1. Halaman Splash / Onboarding


<p align="center"><<img width="630" height="907" alt="WhatsApp Image 2026-12-09 at 09 40 51" src="https://github.com/user-attachments/assets/1fd393e1-97b8-40ec-9957-8ebed050b9df" />
></p>

---

### 2. Halaman Utama Katalog Buku (Light Mode & Dark Mode)


| ☀️ Light Mode | 🌙 Dark Mode |
| :---: | :---: |
|<img width="636" height="911" alt="WhatsApp Image 2026-12-09 at 09 59 20" src="https://github.com/user-attachments/assets/d8768522-2cdf-440c-828a-e895f7de8c60" /> |<img width="638" height="935" alt="WhatsApp Image 2026-12-09 at 10 10 11 (1)" src="https://github.com/user-attachments/assets/cd180b52-f02b-4e8b-bad3-b7fb580daf52" />|

---

### 3. Halaman Tambah Buku (Form + Koordinat Lokasi LBS)


<p align="center"><<img width="630" height="913" alt="WhatsApp Image 2026-12-09 at 10 00 09" src="https://github.com/user-attachments/assets/eceeb7d7-fac1-4da9-89ef-75b67b66ebfb" />
></p>

---

### 4. Halaman Detail Buku & Perubahan Status Baca


<p align="center"><<img width="625" height="917" alt="WhatsApp Image 2026-12-09 at 10 01 53" src="https://github.com/user-attachments/assets/e62b11ac-d103-42e0-ba2f-a6a7f1a1f308" />
></p>

---

### 5. Halaman Ringkasan & Pengaturan Bahasa (EN & ID)

| 🇬🇧 Bahasa Inggris (`EN`) | 🇮🇩 Bahasa Indonesia (`ID`) |
| :---: | :---: |
|<img width="645" height="927" alt="WhatsApp Image 2026-12-09 at 10 09 59" src="https://github.com/user-attachments/assets/b2f71955-cf4d-411f-84ad-d41a01d5daa0" />|<img width="666" height="932" alt="WhatsApp Image 2026-12-09 at 10 09 59 (1)" src="https://github.com/user-attachments/assets/fcde7812-b71b-48c0-b677-0e6dca389c22" />|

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
