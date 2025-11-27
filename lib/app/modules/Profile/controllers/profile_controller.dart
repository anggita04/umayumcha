import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class ProfileController extends GetxController {
  var name = "Anggita".obs;
  var email = "nggit123@gmail.com".obs;

  void logout() {
    // Tambahkan logika logout di sini (misal: hapus token, arahkan ke login page)
    Get.snackbar("Logout", "Kamu berhasil logout");
    Get.offAllNamed(Routes.ONEBOARDING_VIEW);
  }

  void editProfile() {
    Get.toNamed(Routes.DETAIL);
  }

  void riwayatPesanan() {
    Get.toNamed('/riwayat_pesanan');
  }
}
