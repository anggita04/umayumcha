import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/register_controller.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFFF7A5C);
    const accentColor = Color(0xFF7F3DFF);
    const gradientBottom = Color(0xFFB49BFF); // 💜 ungu lembut

    final screenHeight = MediaQuery.of(context).size.height;
    final verticalSpace = screenHeight * 0.025;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Container(
            height: screenHeight,
            width: double.infinity,
          decoration: const BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Colors.white,
      Color(0xFFF6F0FF),
      Color(0xFFB49BFF),
    ],
    stops: [0.0, 0.7, 1.0], // ⬅️ ungu muncul lebih di bawah
  ),
),

            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: screenHeight * 0.04),

                  // 🧁 Logo
                  Hero(
                    tag: 'uma_logo',
                    child: Image.asset(
                      'assets/images/LOGO.png',
                      height: screenHeight * 0.17,
                    ),
                  ),
                  SizedBox(height: verticalSpace * 1.5),

                  // 📝 Judul
                  const Text(
                    "BUAT AKUN BARU",
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 28,
                      color: Color(0xFF1A1A1A),
                      letterSpacing: 1.5,
                      height: 1.3,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),

                  Text(
                    "Daftar untuk memulai pengalaman Anda",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: verticalSpace * 2),

                  // 🧾 Input Nama
                  _buildModernTextField(
                    controller: controller.nameController,
                    hintText: 'Nama Lengkap',
                    icon: Icons.person_outline_rounded,
                  ),
                  SizedBox(height: verticalSpace),

                  // 🧾 Input Email
                  _buildModernTextField(
                    controller: controller.emailController,
                    hintText: 'Alamat Email',
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(height: verticalSpace),

                  // 🧾 Input Password
                  _buildModernTextField(
                    controller: controller.passwordController,
                    hintText: 'Kata Sandi',
                    icon: Icons.lock_outline_rounded,
                    isPassword: true,
                  ),
                  SizedBox(height: verticalSpace * 2),

                  // 🔘 Tombol Daftar — proporsional & tanpa card
                  Align(
                    alignment: Alignment.center,
                    child: SizedBox(
                      width: Get.width * 0.75, // tidak full biar rapi
                      height: 55,
                      child: ElevatedButton(
                        onPressed: controller.register,
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          shadowColor: Colors.transparent,
                          backgroundColor: Colors.transparent,
                        ),
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFF9D5CFF),
                                Color(0xFF7F3DFF),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Container(
                            alignment: Alignment.center,
                            child: const Text(
                              'DAFTAR SEKARANG',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 17,
                                color: Colors.white,
                                letterSpacing: 1.1,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: verticalSpace * 1.5),

                  // 🔗 Sudah punya akun?
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Sudah Punya Akun?",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[700],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 6),
                      GestureDetector(
                        onTap: () => Get.toNamed('/login'),
                        child: const Text(
                          "Login",
                          style: TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: screenHeight * 0.05),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // 🌸 Widget input modern
  Widget _buildModernTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool isPassword = false,
    TextInputType? keyboardType,
  }) {
    return SizedBox(
      height: 62,
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: keyboardType,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Color(0xFF1A1A1A),
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.grey[400],
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
          prefixIcon: Icon(
            icon,
            color: const Color(0xFF7F3DFF),
            size: 24,
          ),
          filled: true,
          fillColor: const Color(0xFFFFF5F5),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 18,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(
              color: Color(0xFF7F3DFF),
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}
