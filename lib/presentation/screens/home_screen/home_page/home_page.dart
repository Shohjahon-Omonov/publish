import 'package:finance_tracker/assets_control/app_colors.dart';
import 'package:finance_tracker/assets_control/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../cubit/transaction_cubit.dart';
import '../../../../domain/entities/transaction_entity.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.backgroundGreenWhite,
      body: BlocBuilder<TransactionCubit, TransactionState>(
        builder: (context, state) {
          // Ma'lumotlarni hisoblash yoki default qiymatlar
          List<TransactionEntity> transactions = [];
          double totalBalance = 0.0;
          double totalIncome = 0.0;
          double totalExpense = 0.0;

          if (state is TransactionLoaded) {
            transactions = state.transactions;
            for (var tx in transactions) {
              if (tx.isIncome) {
                totalIncome += tx.amount;
                totalBalance += tx.amount;
              } else {
                totalExpense += tx.amount;
                totalBalance -= tx.amount;
              }
            }
          }

          double expenseRatio = totalBalance > 0 ? (totalExpense / (totalBalance + totalExpense)) : 0.0;
          return SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 60),
            // 1. Profil va Salomlashish
            _buildHeader(),

            const SizedBox(height: 25),

            // 2. Balans va Dinamik Linear Progress
                  _buildBalanceCard(expenseRatio, totalBalance, totalIncome, totalExpense),
            const SizedBox(height: 30),

            // 3. Maqsadli Jamg'arma (Savings Goals)
            const Text(
              "Savings Goals",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            _buildSavingsGoal(),

            const SizedBox(height: 30),

                  // 4. Oxirgi tranzaksiyalar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Recent Transactions",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text("See All", style: TextStyle(color: Appcolors.mainGreen)),
                ),
              ],
            ),

                  // Dinamik Tranzaksiyalar qismi (State bo'yicha)
                  state is TransactionLoading
                      ? const Center(child: Padding(padding: EdgeInsets.all(20), child: CircularProgressIndicator()))
                      : state is TransactionError
                          ? Center(child: Text('Xatolik: ${state.message}'))
                          : _buildRecentTransactions(transactions),
            
            const SizedBox(height: 100), // Navigatsiya bari uchun joy
          ],
        ),
    );
      },
        ),
      );
  }

  // Profil Header
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Salom,", style: TextStyle(color: Colors.black54, fontSize: 16)),
            Text(
              "Alisher Valiyev 👋",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        CircleAvatar(
          radius: 25,
          backgroundColor: Appcolors.lightGreen,
          child: SvgPicture.asset(AppImage.profile, width: 30),
        ),
      ],
    );
  }

  // Balans kartasi va Rang o'zgaruvchi Linear Progress
  Widget _buildBalanceCard(double ratio, double totalBalance, double totalIncome, double totalExpense) {
    // Rang mantiqi: <50% yashil, 50-70% sariq, >70% qizil
    Color progressColor = Appcolors.mainGreen;
    if (ratio >= 0.7) {
      progressColor = Colors.redAccent;
    } else if (ratio >= 0.5) {
      progressColor = Colors.orangeAccent;
    }

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Total Balance", style: TextStyle(color: Colors.black54, fontSize: 14)),
          const SizedBox(height: 5),
          Text(
            "\$${totalBalance.toStringAsFixed(2)}",
            style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          // Linear Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: ratio.clamp(0.0, 1.0),
              minHeight: 12,
              backgroundColor: Appcolors.lightGreen.withOpacity(0.3),
              valueColor: AlwaysStoppedAnimation<Color>(progressColor),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "${(ratio * 100).toInt()}% of budget used",
            style: TextStyle(color: progressColor, fontWeight: FontWeight.w600, fontSize: 12),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMiniStat("Income", totalIncome, Icons.arrow_downward, Colors.green),
              _buildMiniStat("Expense", totalExpense, Icons.arrow_upward, Colors.redAccent),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMiniStat(String title, double amount, IconData icon, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 4),
            Text(title, style: const TextStyle(color: Colors.black54, fontSize: 12)),
          ],
        ),
        Text("\$${amount.toStringAsFixed(0)}", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }

  // Maqsadli Jamg'arma (Circle Progress bilan)
  Widget _buildSavingsGoal() {
    double goalPercent = 0.65; // 65% yig'ilgan

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Appcolors.mainGreen,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          // Circle Progress
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 70,
                height: 70,
                child: CircularProgressIndicator(
                  value: goalPercent,
                  strokeWidth: 8,
                  backgroundColor: Colors.white24,
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
              const Icon(Icons.directions_car, color: Colors.white, size: 30),
            ],
          ),
          const SizedBox(width: 20),
          // Goal Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Buy a New Car",
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  "Goal: \$25,000",
                  style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14),
                ),
                const SizedBox(height: 8),
                Text(
                  "Saved: \$16,250",
                  style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
        ],
      ),
    );
  }

  // Oxirgi tranzaksiyalar ro'yxati (Dinamik)
  Widget _buildRecentTransactions(List<TransactionEntity> transactions) {
    if (transactions.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(
          child: Text(
            "Hozircha tranzaksiyalar mavjud emas",
            style: TextStyle(color: Colors.black45, fontSize: 14),
          ),
        ),
      );
    }

    // Oxirgi 10 tasini olish
    final recentList = transactions.reversed.take(10).toList();

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: recentList.length,
      itemBuilder: (context, index) {
        final tx = recentList[index];
        
        // Kategoriya nomiga qarab mos keluvchi ikonkani tanlash
        String iconPath = AppImage.categoryFood;
        final catLower = tx.category.toLowerCase();
        if (catLower.contains('transport') || catLower.contains('car')) {
          iconPath = AppImage.categoryTransport;
        } else if (catLower.contains('salary') || catLower.contains('bonus') || catLower.contains('income')) {
          iconPath = AppImage.transaction;
        } else {
          iconPath = AppImage.category;
        }

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Appcolors.lightGreen.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: SvgPicture.asset(iconPath, width: 24, height: 24),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tx.title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "${tx.category} • ${_formatDate(tx.date)}",
                      style: const TextStyle(color: Colors.black45, fontSize: 12),
                    ),
                  ],
                ),
              ),
              Text(
                "${tx.isIncome ? '+' : '-'}\$${tx.amount.toStringAsFixed(2)}",
                style: TextStyle(
                  color: tx.isIncome ? Colors.green : Colors.redAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    if (date.year == now.year && date.month == now.month && date.day == now.day) {
      return "Bugun";
    }
    return "${date.day}.${date.month}.${date.year}";
  }
}
