import 'package:finance_tracker/assets_control/app_colors.dart';
import 'package:finance_tracker/assets_control/app_image.dart';
import 'package:finance_tracker/presentation/cubit/transaction_cubit.dart';
import 'package:finance_tracker/presentation/screens/add_transaction_screen/add_transaction_screen.dart';
import 'package:finance_tracker/presentation/screens/home_screen/analysis_page/analysis_page.dart';
import 'package:finance_tracker/presentation/screens/home_screen/categories_page/categories_page.dart';
import 'package:finance_tracker/presentation/screens/home_screen/home_page/home_page.dart';
import 'package:finance_tracker/presentation/screens/home_screen/profile_page/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _selectedIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  final List<Widget> _pages = [
    const HomePage(),
    const AnalysisPage(),
    const CategoriesPage(),
    const ProfilePage(),
  ];

  void _onItemTapped(int pageIndex, int navIndex) {
    setState(() {
      _selectedIndex = navIndex;
    });
    _pageController.animateToPage(
      pageIndex,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.backgroundGreenWhite,
      extendBody: true,
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index >= 2 ? index + 1 : index;
          });
        },
        children: _pages,
      ),

      // MARZAKIY FAB TUGMASI
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddTransactionScreen()),
          );
          // Agar tranzaksiya muvaffaqiyatli qo'shilib qaytsa, ma'lumotlarni yangilash
          if (result == true && mounted) {
            context.read<TransactionCubit>().fetchTransactions();
          }
        },
        backgroundColor: Appcolors.mainGreen,
        elevation: 10,
        highlightElevation: 0,
        child: Icon(Icons.add, size: 30, color: Appcolors.backgroundGreenWhite,),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // CUSTOM BOTTOM NAVIGATION BAR
      bottomNavigationBar: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            height: 75, // Balandlikni kichraytirdik
            decoration: BoxDecoration(
              color: Appcolors.lightGreen,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(30),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.only(
                bottom: 8,
                top: 8,
              ), // Elementlarni pastroqqa tushirish
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment:
                    CrossAxisAlignment.end, // Elementlarni pastdan tekislash
                children: [
                  _buildNavItem(0, 0, AppImage.bottomNavigatorHome, "Home"),
                  _buildNavItem(
                    1,
                    1,
                    AppImage.bottomNavigatorAnalitc,
                    "Analysis",
                  ),

                  // FAB uchun o'rtadagi bo'sh joy
                  const SizedBox(width: 50),

                  _buildNavItem(2, 3, AppImage.category, "Categories"),
                  _buildNavItem(3, 4, AppImage.profile, "Profile"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    int pageIndex,
    int navIndex,
    String iconPath,
    String label,
  ) {
    bool isSelected = _selectedIndex == navIndex;

    return GestureDetector(
      onTap: () => _onItemTapped(pageIndex, navIndex),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 70,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Ikonka
            SvgPicture.asset(
              iconPath,
              width: 22,
              height: 22,
              colorFilter: ColorFilter.mode(
                isSelected
                    ? Appcolors.mainGreen
                    : Appcolors.littersAndIcons.withOpacity(0.5),
                BlendMode.srcIn,
              ),
            ),

            // Dinamik Label (Faqat tanlangan bo'lsa ko'rinadi)
            AnimatedCrossFade(
              duration: const Duration(milliseconds: 200),
              firstChild: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Appcolors.mainGreen,
                  ),
                ),
              ),
              secondChild: const SizedBox(height: 0),
              crossFadeState: isSelected
                  ? CrossFadeState.showFirst
                  : CrossFadeState.showSecond,
            ),
            const SizedBox(height: 8), // Pastki qismdan ozroq masofa
          ],
        ),
      ),
    );
  }
}
