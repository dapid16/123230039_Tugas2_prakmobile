# Tugas 2 Praktikum Teknologi dan Pemrograman Mobile 

**Nama** : Muhammad David Firdaus  
**NIM** : 123230039  
**Kelas** : IF - F  

---

## Penjelasan Pengerjaan Tugas

Pada tugas praktikum ini, saya telah menambahkan fitur **Keranjang Belanja (Cart)** pada aplikasi e-commerce sederhana dengan menerapkan State Management, Dependency Injection, dan Route Management menggunakan package **GetX**. 

Berikut adalah rincian pengerjaan sesuai dengan kriteria instruksi tugas:

1. **Pembuatan `CartController` (State Management)**
   - Membuat controller khusus keranjang belanja yang menyimpan daftar produk menggunakan `RxList` (`<Product>[].obs`) agar reaktif.
   - Mengimplementasikan *method* untuk **menambah produk** (`addToCart`), **menghapus produk** (`removeFromCart`), serta sebuah *getter* untuk **menghitung total harga** secara otomatis (`totalPrice`).

2. **Penerapan UI Reaktif dengan `Obx()`**
   - Menambahkan *badge* jumlah item keranjang di AppBar pada `ProductPage`. Badge ini dibungkus menggunakan `Obx()` sehingga angkanya terupdate secara otomatis dan *real-time* setiap kali ada produk yang ditambahkan.
   - Membangun `CartPage` yang menampilkan daftar produk di dalam keranjang beserta **total harga** keseluruhannya, yang juga dibungkus dengan `Obx()` agar tampilannya sinkron dengan data di controller.

3. **Integrasi Tombol dan Aksi**
   - Menambahkan tombol **"Tambahkan ke Keranjang"** pada `ProductDetailPage` yang apabila ditekan akan memanggil method `addToCart` dari `CartController`.
   - Menambahkan tombol hapus (ikon *trash*) pada list produk di `CartPage` agar *user* dapat menghapus item dari keranjang.

4. **Konfigurasi Routing dan Dependency Injection**
   - Menggunakan *Named Routes* dengan mendaftarkan rute khusus untuk keranjang (`/cart`) di dalam `AppPages` dan `AppRoutes`.
   - Membuat `CartBinding` yang berisi `Get.lazyPut(() => CartController())` dan menghubungkannya dengan route `CartPage` di `AppPages`.
   - Menambahkan injeksi `CartController` pada `ProductBinding` di awal untuk memastikan badge pada halaman utama tidak mengalami *error controller not found* saat aplikasi pertama kali dimuat.
