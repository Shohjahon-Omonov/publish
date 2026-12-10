import 'package:finance_tracker/assets_control/app_colors.dart';
import 'package:finance_tracker/assets_control/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/di.dart';
import '../../cubit/transaction_cubit.dart';
import '../../../domain/entities/transaction_entity.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  // Holatlar
  bool _isExpense = true; // true - Chiqim, false - Kirim
  String? _selectedCategory;
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  // Kategoriyalar ro'yxati
  final List<Map<String, String>> _expenseCategories = [
    {"name": "Food", "icon": AppImage.categoryFood},
    {"name": "Transport", "icon": AppImage.categoryTransport},
    {"name": "Shopping", "icon": AppImage.category},
    {"name": "Health", "icon": AppImage.category},
  ];

  final List<Map<String, String>> _incomeCategories = [
    {"name": "Salary", "icon": AppImage.transaction},
    {"name": "Bonus", "icon": AppImage.transaction},
    {"name": "Gift", "icon": AppImage.transaction},
    {"name": "Investment", "icon": AppImage.transaction},
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<TransactionCubit>(),
      child: BlocConsumer<TransactionCubit, TransactionState>(
        listener: (context, state) {
          if (state is TransactionLoaded) {
            Navigator.pop(context, true);
          } else if (state is TransactionError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Xatolik: ${state.message}")),
            );
          }
        },
        builder: (context, state) {
          bool isLoading = state is TransactionLoading;

          return Scaffold(
            backgroundColor: Appcolors.backgroundGreenWhite,
            appBar: AppBar(
              title: const Text("Add Transaction", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Kirim/Chiqim tanlash (Toggle)
                  _buildTypeToggle(),

                  const SizedBox(height: 25),

                  // 2. Qiymat kiritish (Amount) - Majburiy
                  const Text("Amount", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 10),
                  _buildAmountField(),

                  const SizedBox(height: 25),

                  // 3. Title kiritish - Majburiy
                  const Text("Title", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 10),
                  _buildTextField(_titleController, "Transaction name (e.g. Dinner)"),

                  const SizedBox(height: 25),

                  // 4. Kategoriyani tanlash - Majburiy
                  const Text("Category", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 15),
                  _buildCategoryGrid(),

                  const SizedBox(height: 25),

                  // 5. Description - Ixtiyoriy
                  const Text("Description (Optional)", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 10),
                  _buildTextField(_descriptionController, "Add more details...", maxLines: 3),

                  const SizedBox(height: 25),

                  // 6. Chek/Kvitansiya yuklash - Ixtiyoriy
                  const Text("Attachment (Optional)", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 10),
                  _buildAttachmentPicker(),

                  const SizedBox(height: 40),

                  // 7. Tasdiqlash tugmasi
                  _buildSaveButton(context, isLoading),
                  
                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // Kirim/Chiqim Switch
  Widget _buildTypeToggle() {
    return Container(
      height: 55,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Appcolors.lightGreen.withOpacity(0.3),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          _buildToggleItem("Expense", true),
          _buildToggleItem("Income", false),
        ],
      ),
    );
  }

  Widget _buildToggleItem(String title, bool isExpense) {
    bool isSelected = _isExpense == isExpense;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() {
          _isExpense = isExpense;
          _selectedCategory = null; // Kategoriya o'zgarganda tozalash
        }),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? (_isExpense ? Colors.redAccent : Appcolors.mainGreen) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            title,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black54,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  // Qiymat kiritish maydoni
  Widget _buildAmountField() {
    return TextField(
      controller: _amountController,
      keyboardType: TextInputType.number,
      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      decoration: InputDecoration(
        hintText: "\$0.00",
        prefixIcon: Icon(Icons.attach_money, color: Appcolors.mainGreen),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
      ),
    );
  }

  // Oddiy matn kiritish maydoni
  Widget _buildTextField(TextEditingController controller, String hint, {int maxLines = 1}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
      ),
    );
  }

  // Kategoriyalar griddi
  Widget _buildCategoryGrid() {
    final list = _isExpense ? _expenseCategories : _incomeCategories;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.8,
      ),
      itemCount: list.length,
      itemBuilder: (context, index) {
        bool isSelected = _selectedCategory == list[index]['name'];
        return GestureDetector(
          onTap: () => setState(() => _selectedCategory = list[index]['name']),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isSelected ? Appcolors.mainGreen : Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    if (isSelected) BoxShadow(color: Appcolors.mainGreen.withOpacity(0.3), blurRadius: 10)
                  ],
                ),
                child: SvgPicture.asset(
                  list[index]['icon']!,
                  width: 25,
                  colorFilter: ColorFilter.mode(isSelected ? Colors.white : Colors.black45, BlendMode.srcIn),
                ),
              ),
              const SizedBox(height: 5),
              Text(
                list[index]['name']!,
                style: TextStyle(fontSize: 11, color: isSelected ? Appcolors.mainGreen : Colors.black54, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      },
    );
  }

  // Fayl yuklash qismi
  Widget _buildAttachmentPicker() {
    return Container(
      width: double.infinity,
      height: 100,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black12, style: BorderStyle.solid),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.cloud_upload_outlined, color: Colors.black26, size: 30),
          Text("Upload Receipt", style: TextStyle(color: Colors.black26)),
        ],
      ),
    );
  }

  // Saqlash tugmasi
  Widget _buildSaveButton(BuildContext context, bool isLoading) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: isLoading ? null : () => _saveTransaction(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: Appcolors.mainGreen,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 5,
        ),
        child: isLoading
            ? const CircularProgressIndicator(color: Colors.white)
            : const Text("Save Transaction", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }

  // Saqlash mantiqi va validatsiya
  void _saveTransaction(BuildContext context) {
    if (_amountController.text.isEmpty || _titleController.text.isEmpty || _selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Iltimos, barcha majburiy maydonlarni to'ldiring!")),
      );
      return;
    }

    final double? amount = double.tryParse(_amountController.text);
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Iltimos, to'g'ri qiymat kiriting!")),
      );
      return;
    }

    // Yangi tranzaksiya obyektini yaratish
    final newTransaction = TransactionEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      amount: amount,
      date: DateTime.now(),
      category: _selectedCategory!,
      isIncome: !_isExpense, // _isExpense true bo'lsa chiqim (isIncome: false)
    );

    // Cubit orqali ma'lumotni qo'shish
    context.read<TransactionCubit>().addTransaction(newTransaction);
  }
}