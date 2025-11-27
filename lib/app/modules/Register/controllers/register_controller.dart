import 'package:get/get.dart';
import 'package:flutter/material.dart';

class RegisterController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void register() {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      Get.snackbar('Gagal', 'Semua kolom harus diisi!',
          backgroundColor: Colors.redAccent, colorText: Colors.white);
    } else {
      // Tambahkan logika register di sini
      Get.snackbar('Berhasil', 'Akun berhasil dibuat!',
          backgroundColor: Colors.green, colorText: Colors.white);
    }
  }
}
