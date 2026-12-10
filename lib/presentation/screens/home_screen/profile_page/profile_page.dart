import 'package:finance_tracker/assets_control/app_colors.dart';
import 'package:finance_tracker/assets_control/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.backgroundGreenWhite,
      body: Column(
        children: [
          // 1. Yuqori qism (Header)
          _buildHeader(),

          const SizedBox(height: 20),

          // 2. Bo'limlar ro'yxati
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
              ),
              child: ListView(
                physics: const BouncingScrollPhysics(),
                children: [
                  const SizedBox(height: 10),
                  _buildProfileItem(
                    icon: Icons.person_outline_rounded,
                    title: "Edit Profile",
                    onTap: () {},
                  ),
                  _buildProfileItem(
                    icon: Icons.settings_outlined,
                    title: "Settings",
                    onTap: () {},
                  ),
                  _buildProfileItem(
                    icon: Icons.help_outline_rounded,
                    title: "Help & Support",
                    onTap: () {},
                  ),
                  const Divider(height: 40, thickness: 1, color: Colors.black12),
                  _buildProfileItem(
                    icon: Icons.logout_rounded,
                    title: "Logout",
                    textColor: Colors.redAccent,
                    iconColor: Colors.redAccent,
                    onTap: () {
                      _showLogoutDialog(context);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Header qismi: Foydalanuvchi rasmi va ismi
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 60, bottom: 30),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Appcolors.lightGreen.withOpacity(0.5),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(40)),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Appcolors.mainGreen, width: 2),
                ),
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.white,
                  child: SvgPicture.asset(
                    AppImage.profile, // Sizdagi profil ikonkasi
                    width: 60,
                    colorFilter: ColorFilter.mode(
                      Appcolors.mainGreen.withOpacity(0.8),
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Appcolors.mainGreen,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.camera_alt, color: Colors.white, size: 18),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          const Text(
            "Alisher Valiyev",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const Text(
            "alisher.dev@example.com",
            style: TextStyle(
              fontSize: 14,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  // Ro'yxat elementlarini yaratuvchi widget
  Widget _buildProfileItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? textColor,
    Color? iconColor,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: (iconColor ?? Appcolors.mainGreen).withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: iconColor ?? Appcolors.mainGreen,
          size: 24,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: textColor ?? Colors.black87,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.black26),
      contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
    );
  }

  // Logout uchun tasdiqlash oynasi
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Haqiqatan ham hisobdan chiqmoqchimisiz?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Bekor qilish", style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              // Chiqish mantiqi
              Navigator.pop(context);
            },
            child: const Text("Chiqish", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}