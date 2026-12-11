# Tugas Rutin 5 — Halaman Menu UMKM Kuliner Medan

## 1. Identitas
- **Nama**  : AZIS KURNIADI
- **NIM**   : 4243250058
- **Kelas** : PSIK24C

## 2. Tangkapan Layar (Mode Terang & Gelap)
**Mode Terang:**
![Mode Terang](./docs/mode_terang.png)

**Mode Gelap:**
![Mode Gelap](./docs/mode_gelap.png)

## 3. Diagram Widget Tree
**Bagian Atas (Header & Kontak):**
![Diagram Widget Tree Bagian Atas](./docs/diagram_atas.png)

**Bagian Bawah (Daftar Menu & Tombol Favorit):**
![Diagram Widget Tree Bagian Bawah](./docs/diagram_bawah.png)
*(Lihat penanda merah: TombolFavorit adalah satu-satunya StatefulWidget, sisanya Stateless)*

## 4. Penjelasan Konsep
Di Flutter, antarmuka dibangun dari komposisi widget yang membentuk Widget Tree. Widget Tree ini bersifat immutable dan hanya berfungsi sebagai konfigurasi UI. Saat terjadi perubahan data, Flutter membandingkan Widget Tree baru dengan Element Tree yang menyimpan state serta BuildContext. Jika tipe dan key cocok, Element Tree dan Render Tree (yang bertugas menghitung layout dan menggambar piksel ke layar) akan diperbarui secara efisien tanpa merender ulang seluruh aplikasi.

Pada aplikasi UMKM ini, saya memilih StatelessWidget untuk `HalamanMenu` dan `KartuMenu` karena tampilannya hanya bergantung pada parameter data dari luar dan tidak berubah saat interaksi pengguna. Sebaliknya, `TombolFavorit

## 5. Pernyataan Penggunaan AI
Saya menggunakan AI (Qwen) sebagai pendamping belajar untuk memahami arsitektur tiga pohon di Flutter (Widget, Element, Render Tree) serta cara kerja Widget Inspector. Seluruh kode saya ketik, uji, dan modifikasi sendiri di VS Code. Penjelasan di README ini saya tulis dengan gaya bahasa saya sendiri setelah memahami alur kodenya.
