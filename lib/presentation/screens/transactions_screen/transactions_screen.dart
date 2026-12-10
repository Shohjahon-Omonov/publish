import 'package:flutter/material.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Money Manager'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section (Welcome & Balance)
            _buildHeader(context),

            // Monthly Stats Section (Total Balance & Expense)
            _buildMonthlyStats(context),

            // Savings Progress Section
            _buildSavingsProgress(context),

            // Weekly Stats Section
            _buildWeeklyStats(context),

            // Transaction List Section
            _buildTransactionList(context),

            // Bottom Navigation Bar
            _buildBottomNav(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Hi, Welcome Back', style: TextStyle(fontWeight: FontWeight.bold)),
        const Text('Good Morning'),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildStatCard(context, 'Total Balance', '\$7,783.00', Colors.teal),
            _buildStatCard(context, 'Total Expense', '-\$1,187.40', const Color(0xFF0056B3)), // Blue color for negative
          ],
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            const Icon(Icons.trending_up, color: Colors.teal),
            const Text('30%'),
            const SizedBox(width: 16),
            const Text('\$20,000.00', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.teal),
            const Text('30% Of Your Expenses, Looks Good.'),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(BuildContext context, String title, String value, Color color) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildMonthlyStats(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _buildStatCard(context, 'Total Balance', '\$7,783.00', Colors.teal)),
        const SizedBox(width: 16),
        Expanded(child: _buildStatCard(context, 'Total Expense', '-\$1,187.40', const Color(0xFF0056B3)),),
      ],
    );
  }

  Widget _buildSavingsProgress(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildStatCard(context, 'Total Balance', '\$7,783.00', Colors.teal)),
            const SizedBox(width: 16),
            Expanded(child: _buildStatCard(context, 'Total Expense', '-\$1,187.40', const Color(0xFF0056B3)),),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(child: _buildProgressIndicator(context, 'Savings On Goals', Icons.trending_up, Colors.teal)),
            const SizedBox(width: 16),
            Expanded(child: _buildProgressIndicator(context, 'Revenue Last Week', Icons.attach_money, const Color(0xFF0056B3)),),
          ],
        ),
      ],
    );
  }

  Widget _buildWeeklyStats(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildStatCard(context, 'Total Balance', '\$7,783.00', Colors.teal)),
            const SizedBox(width: 16),
            Expanded(child: _buildStatCard(context, 'Total Expense', '-\$1,187.40', const Color(0xFF0056B3)),),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(child: _buildProgressIndicator(context, 'Savings On Goals', Icons.trending_up, Colors.teal)),
            const SizedBox(width: 16),
            Expanded(child: _buildProgressIndicator(context, 'Revenue Last Week', Icons.attach_money, const Color(0xFF0056B3)),),
          ],
        ),
      ],
    );
  }

  Widget _buildTransactionList(BuildContext context) {
    return Column(
      children: [
        // Monthly Filter Tabs
        Row(
          children: [
            const Text('Monthly', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(width: 16),
            const Text('Weekly'),
            const SizedBox(width: 16),
            const Text('Daily'),
          ],
        ),
        const SizedBox(height: 24),
        // Transactions List
        Column(
          children: [
            _buildTransactionItem(context, 'Salary', '\$4,000.00', Icons.account_balance_wallet, Colors.teal),
            const SizedBox(height: 16),
            _buildTransactionItem(context, 'Groceries', '-\$100.00', Icons.shopping_bag, const Color(0xFF0056B3)),
            const SizedBox(height: 16),
            _buildTransactionItem(context, 'Rent', '-\$674.40', Icons.home, const Color(0xFF0056B3)),
          ],
        ),
      ],
    );
  }

  Widget _buildBottomNav() {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.teal),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavButton(Icons.home, 'Home'),
          const SizedBox(width: 16),
          _buildNavButton(Icons.trending_up, 'Stats'),
          const SizedBox(width: 16),
          _buildNavButton(Icons.swap_horiz, 'Transfer'),
          const SizedBox(width: 16),
          _buildNavButton(Icons.layers, 'Wallet'),
          const SizedBox(width: 16),
          _buildNavButton(Icons.person, 'Profile'),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator(BuildContext context, String title, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 40),
        const SizedBox(height: 8),
        Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildNavButton(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.teal, size: 30),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildTransactionItem(BuildContext context, String title, String value, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 40),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
            const SizedBox(height: 4),
            Text(value, style: TextStyle(color: color)),
          ],
        ),
      ],
    );
  }
}