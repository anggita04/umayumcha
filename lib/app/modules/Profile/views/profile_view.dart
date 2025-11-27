import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import '../../../routes/app_pages.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(

    decoration: const BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Colors.white,          // putih di atas
      Color(0xFFB49BFF),     // ungu di bawah
    ],
    stops: [0.6, 1.0], // 🔥 putih 60% atas, ungu mulai muncul di bawah
  ),
),


        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 50),

                      // Foto Profil
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white,
                            width: 4,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: const CircleAvatar(
                          radius: 65,
                          backgroundImage: AssetImage('assets/images/zila.jpg'),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Nama
                      Obx(() => Text(
                            controller.name.value,
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              letterSpacing: 0.5,
                            ),
                          )),

                      const SizedBox(height: 6),

                      // Email
                      Obx(() => Text(
                            controller.email.value,
                            style: const TextStyle(
                              fontSize: 15,
                              color: Colors.black87,
                              letterSpacing: 0.3,
                            ),
                          )),

                      const SizedBox(height: 50),

                      // Menu Items dengan Card Style
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: Column(
                          children: [
                            _buildMenuCard(
                              icon: Icons.person_outline,
                              title: "Edit Profile",
                              subtitle: "Update your information",
                              onTap: controller.editProfile,
                            ),
                            const SizedBox(height: 12),
                            _buildMenuCard(
                              icon: Icons.receipt_long_outlined,
                              title: "Riwayat Pesanan",
                              subtitle: "View order history",
                              onTap: controller.riwayatPesanan,
                            ),
                            const SizedBox(height: 12),
                            _buildMenuCard(
                              icon: Icons.settings_outlined,
                              title: "Settings",
                              subtitle: "App preferences",
                              onTap: () {},
                            ),
                            const SizedBox(height: 12),
                            _buildMenuCard(
                              icon: Icons.help_outline,
                              title: "Help & Support",
                              subtitle: "Get assistance",
                              onTap: () {},
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Tombol Logout
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton.icon(
                            onPressed: controller.logout,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF6C3FE8),
                              elevation: 5,
                              shadowColor: const Color(0xFF6C3FE8).withOpacity(0.4),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            icon: const Icon(
                              Icons.logout,
                              color: Colors.white,
                              size: 22,
                            ),
                            label: const Text(
                              "LOGOUT",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),

              // Bottom Navigation
              Container(
                height: 75,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5EBF3),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 10,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.offAllNamed(Routes.DASHBOARD);
                      },
                      child: _buildNavItem(
                        icon: Icons.home_rounded,
                        label: "Home",
                        isActive: false,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.offAllNamed(Routes.PROFILE);
                      },
                      child: _buildNavItem(
                        icon: Icons.person_rounded,
                        label: "Profile",
                        isActive: true,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE4DD), // background icon lembut pink
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.person_outline,
                  size: 24,
                  color: Color(0xFFFF785B), // 💖 warna pink FF785B
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: Colors.grey[400],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required bool isActive,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: 28,
          color: isActive ? const Color(0xFFFF785B) : Colors.grey[600],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            color: isActive ? const Color(0xFFFF785B) : Colors.grey[600],
          ),
        ),
      ],
    );
  }
}
