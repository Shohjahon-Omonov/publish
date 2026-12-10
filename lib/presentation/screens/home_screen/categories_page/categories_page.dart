// Kategoriyalar uchun model
import 'package:finance_tracker/assets_control/app_colors.dart';
import 'package:finance_tracker/assets_control/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CategoryItem {
  final String name;
  final String icon;
  CategoryItem({required this.name, required this.icon});
}

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Namuna uchun ma'lumotlar
    final List<CategoryItem> categories = [
      CategoryItem(name: "Food", icon: AppImage.categoryFood),
      CategoryItem(name: "Transport", icon: AppImage.categoryTransport),
      CategoryItem(name: "Shopping", icon: AppImage.category),
      CategoryItem(name: "Health", icon: AppImage.category),
      CategoryItem(name: "Education", icon: AppImage.category),
      CategoryItem(name: "Gifts", icon: AppImage.category),
      CategoryItem(name: "Entertainment", icon: AppImage.category),
      CategoryItem(name: "Bills", icon: AppImage.category),
    ];

    return Scaffold(
      backgroundColor: Appcolors.backgroundGreenWhite,
      appBar: AppBar(
        title: const Text(
          "Categories",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 100), // Pastdan joy tashlaymiz (Nav bar uchun)
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 3 ta ustun
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          childAspectRatio: 0.85, // Elementlar balandligi
        ),
        itemCount: categories.length + 1, // +1 "Add" tugmasi uchun
        itemBuilder: (context, index) {
          if (index == categories.length) {
            // OXIRGI ELEMENT: ADD TUGMASI
            return _buildAddButton();
          }
          // KATEGORIYA ELEMENTI
          return _buildCategoryCard(categories[index]);
        },
      ),
    );
  }

  // Kategoriya kartochkasi
  Widget _buildCategoryCard(CategoryItem item) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Appcolors.lightGreen.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              item.icon,
              width: 30,
              height: 30,
              colorFilter: ColorFilter.mode(Appcolors.mainGreen, BlendMode.srcIn),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            item.name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  // Qo'shish tugmasi
  Widget _buildAddButton() {
    return GestureDetector(
      onTap: () {
        // Yangi kategoriya qo'shish mantiqi
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Appcolors.mainGreen.withOpacity(0.5),
            style: BorderStyle.solid,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_circle_outline, size: 40, color: Appcolors.mainGreen),
            const SizedBox(height: 8),
            Text(
              "Add New",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Appcolors.mainGreen,
              ),
            ),
          ],
        ),
      ),
    );
  }
}