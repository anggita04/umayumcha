import 'package:get/get.dart';
import 'package:flutter/material.dart';

class DetailController extends GetxController {
  final nameController = TextEditingController(text: "Anggita");
  final emailController = TextEditingController(text: "nggit123@gmail.com");
  final passwordController = TextEditingController(text: "12345678");
  
  var isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void saveChanges() {
    Get.snackbar(
      'Berhasil',
      'Perubahan profil telah disimpan!',
      backgroundColor: Colors.greenAccent,
      colorText: Colors.black,
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
