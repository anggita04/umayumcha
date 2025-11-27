import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/oneboarding_view_controller.dart';
import '../../../routes/app_pages.dart';

class OneboardingViewView extends GetView<OneboardingViewController> {
  const OneboardingViewView({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFFF7A66);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFFFFF),
              Color(0xFFF5EDFF),
              Color(0xFFDEC4FF),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              children: [
                const Spacer(flex: 2), // 🔼 Naikin semua konten lebih atas

                // Logo
                Center(
                  child: Image.asset(
                    'assets/images/LOGO.png',
                    height: 250,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 8),

                // Judul
                Text(
                  'Selamat Datang\ndi Umayumcha',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'BalooBhaina Bold',
                    fontWeight: FontWeight.w800,
                    color: Colors.black,
                    height: 1,
                    fontSize: 32,
                  ),
                ),
                const SizedBox(height: 12),

                // Subjudul
                Text(
                  'Waktunya cobain rasa segar dan unik\nkhas Uma Yum Cha!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black.withOpacity(0.7),
                    height: 1.2,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                const Spacer(flex: 1),

                // Tombol Login
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.toNamed(Routes.LOGIN);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Login',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Tombol Daftar
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: OutlinedButton(
                    onPressed: () {
                      Get.toNamed(Routes.REGISTER);
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black,
                      side: const BorderSide(
                        color: Color(0xFFFFA197),
                        width: 2,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      backgroundColor: const Color(0xFFFFF5F3),
                    ),
                    child: const Text(
                      'Daftar',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),

                const Spacer(flex: 1), // 🔽 Biar bagian bawah nggak terlalu kosong
              ],
            ),
          ),
        ),
      ),
    );
  }
}
