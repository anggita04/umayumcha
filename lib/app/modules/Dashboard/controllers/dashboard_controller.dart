import 'package:get/get.dart';

class DashboardController extends GetxController {
  var username = "Anggita".obs;

  // Dummy data
  final categories = [
    {"title": "Dimsum", "image": "assets/images/DIMSUM.png"},
    {"title": "Bakpao", "image": "assets/images/BAKPAU.png"},
    {"title": "Minuman", "image": "assets/images/MINUMAN.png"},
  ];

  final popularItems = [
    {"title": "Dimsum Ayam", "price": "Rp. 10.000", "image": "assets/images/DIMSUM MENU.jpg"},
    {"title": "Bakpau Coklat", "price": "Rp. 6.000", "image": "assets/images/BAKPAU POPULER.png"},
  ];

  // Cart state
  final cart = <Map<String, String>>[].obs;

  void addToCart(Map<String, String> item) {
    cart.add(item);
    Get.snackbar(
      'Ditambahkan',
      '${item['title']} masuk keranjang',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
