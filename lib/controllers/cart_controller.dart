import 'package:get/get.dart';
import '../models/product.dart';

class CartController extends GetxController {
  final RxList<Product> cartItems = <Product>[].obs;

  // Menambah produk ke keranjang
  void addToCart(Product product) {
    cartItems.add(product);
    Get.snackbar(
      "Berhasil", 
      "${product.title} ditambahkan ke keranjang",
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Menghapus produk dari keranjang
  void removeFromCart(Product product) {
    cartItems.remove(product);
    Get.snackbar(
      "Dihapus", 
      "${product.title} dihapus dari keranjang",
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Menghitung total harga
  double get totalPrice => cartItems.fold(0, (sum, item) => sum + item.price);
  
  // Mengambil jumlah item untuk badge
  int get itemCount => cartItems.length;
}