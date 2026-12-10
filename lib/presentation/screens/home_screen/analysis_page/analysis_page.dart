import 'package:finance_tracker/assets_control/app_colors.dart';
import 'package:finance_tracker/assets_control/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AnalysisPage extends StatefulWidget {
  const AnalysisPage({super.key});

  @override
  State<AnalysisPage> createState() => _AnalysisPageState();
}

class _AnalysisPageState extends State<AnalysisPage> {
  // Filtrlar uchun holat (0: Kun, 1: Hafta, 2: Oy, 3: Yil)
  int _selectedFilterIndex = 1; 
  final List<String> _filters = ["Daily", "Weekly", "Monthly", "Yearly"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.backgroundGreenWhite,
      appBar: AppBar(
        title: const Text("Analysis", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Balans va Chiqim kartasi
            _buildBalanceCard(),

            const SizedBox(height: 25),

            // 2. Vaqt filtrlari (Tabs)
            _buildTimeFilter(),

            const SizedBox(height: 25),

            // 3. Grafik/Kategoriyalar bo'yicha tahlil
            const Text(
              "Spending Breakdown",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            _buildCategoryAnalysis(),

            const SizedBox(height: 25),

            // 4. Tanlangan vaqtdagi tranzaksiyalar
            const Text(
              "Recent Transactions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildTransactionList(),
            
            const SizedBox(height: 100), // Navigatsiya bari uchun bo'shliq
          ],
        ),
      ),
    );
  }

  // Jami balans va sarf ko'rsatuvchi karta
  Widget _buildBalanceCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Appcolors.mainGreen,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Appcolors.mainGreen.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text("Total Balance", style: TextStyle(color: Colors.white70, fontSize: 16)),
          const SizedBox(height: 8),
          const Text("\$12,500.00", style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          const Divider(color: Colors.white24),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildBalanceInfo("Income", "\$5,200.00", Icons.arrow_downward),
              Container(height: 40, width: 1, color: Colors.white24),
              _buildBalanceInfo("Expenses", "\$1,200.00", Icons.arrow_upward),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceInfo(String label, String amount, IconData icon) {
    return Row(
      children: [
        CircleAvatar(
          radius: 15,
          backgroundColor: Colors.white24,
          child: Icon(icon, color: Colors.white, size: 16),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
            Text(amount, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }

  // Vaqt filtrlari (Kun, Hafta...)
  Widget _buildTimeFilter() {
    return Container(
      height: 45,
      decoration: BoxDecoration(
        color: Appcolors.lightGreen.withOpacity(0.3),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: List.generate(_filters.length, (index) {
          bool isSelected = _selectedFilterIndex == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedFilterIndex = index),
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? Appcolors.mainGreen : Colors.transparent,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  _filters[index],
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black54,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // Kategoriyalar bo'yicha grafik tahlil
  Widget _buildCategoryAnalysis() {
    final categories = [
      {"name": "Food", "amount": "\$450.00", "percent": 0.4, "icon": AppImage.categoryFood},
      {"name": "Transport", "amount": "\$200.00", "percent": 0.2, "icon": AppImage.categoryTransport},
    ];

    return Column(
      children: categories.map((cat) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 15),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(cat['icon'] as String, width: 24, height: 24, color: Appcolors.mainGreen),
                      const SizedBox(width: 12),
                      Text(cat['name'] as String, style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  Text(cat['amount'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: cat['percent'] as double,
                  minHeight: 8,
                  backgroundColor: Appcolors.lightGreen,
                  valueColor: AlwaysStoppedAnimation<Color>(Appcolors.mainGreen),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // Tranzaksiyalar ro'yxati
  Widget _buildTransactionList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 3,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Appcolors.lightGreen.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: SvgPicture.asset(AppImage.transaction, width: 20, height: 20),
              ),
              const SizedBox(width: 15),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Dinner with friends", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text("Food • Today", style: TextStyle(color: Colors.black45, fontSize: 12)),
                  ],
                ),
              ),
              const Text("-\$85.00", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
        );
      },
    );
  }
}