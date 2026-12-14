# MATCHA HOUSE

Aplikasi Flutter demo toko matcha dengan landing page responsif, katalog, promo, favorit, detail produk, keranjang, dan checkout. Data pesanan disimpan sementara di memori; formulir kontak dan checkout belum terhubung ke backend atau payment gateway.

Setelah login demo, Pembeli diarahkan ke tampilan toko, sedangkan Penjual melihat jumlah produk, jumlah pesanan, dan daftar pesanan yang dapat difilter berdasarkan status lalu diverifikasi. Pesanan disimpan sementara di memori selama aplikasi berjalan; belum ada backend atau penyimpanan permanen.

Checkout menyediakan Cash on delivery dan QRIS. QRIS ditampilkan dari aset `assets/images/qris.png`; pembayaran belum diproses atau diverifikasi otomatis oleh aplikasi.

## Menjalankan dari VS Code

1. Pasang Flutter SDK dan ekstensi **Flutter** (Dart akan ikut terpasang) di VS Code.
2. Buka folder project ini, lalu pilih device melalui **Flutter: Select Device**.
3. Buka terminal di folder project dan jalankan:

   ```sh
   flutter pub get
   flutter run
   ```

   Untuk menjalankan versi web, pilih Chrome sebagai device atau gunakan `flutter run -d chrome`.

Gambar produk dimuat dari Unsplash, sehingga perlu koneksi internet. Jika gambar tidak tersedia, aplikasi menampilkan placeholder.

## Struktur penting

- `lib/main.dart` — state aplikasi, navigasi, favorit, dan keranjang.
- `lib/screens/` — beranda, pesanan penjual, about, contact, detail, cart, checkout.
- `lib/widgets/` — navbar, carousel promo, kategori, dan card produk.
- `lib/models/`, `lib/data/`, `lib/theme/` — model, dummy data, serta tema dan format harga.

Harga ukuran Small lebih murah Rp3.000 dan Large lebih mahal Rp10.000 dari harga dasar. Ongkos kirim Rp10.000 dan gratis untuk pesanan minimal Rp75.000.
