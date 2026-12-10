import 'package:finance_tracker/assets_control/app_colors.dart';
import 'package:finance_tracker/assets_control/app_fonts.dart';
import 'package:finance_tracker/presentation/widgets/input_styles.dart';
import 'package:flutter/material.dart';

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _isConfirmVisible = false;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.mainGreen,
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Container(
                    color: Appcolors.mainGreen,
                    child: Column(
                      children: [
                        const SizedBox(height: 40),
                        Center(
                          child: Text(
                            'New Password',
                            style: AppFonts.semiBold.copyWith(
                              fontSize: 30,
                              color: Appcolors.littersAndIcons,
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: Appcolors.backgroundGreenWhite,
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(60),
                              ),
                            ),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 32),
                                  Text(
                                    "Your new password must be different from previously used passwords.",
                                    style: AppFonts.light.copyWith(
                                      fontSize: 16,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                  const SizedBox(height: 40),
                                  
                                  // Yangi parol kiritish
                                  _buildLabel("New Password"),
                                  const SizedBox(height: 8),
                                  TextFormField(
                                    controller: _passwordController,
                                    obscureText: !_isPasswordVisible,
                                    decoration: InputStyles.inputDecoration("Enter new password")
                                        .copyWith(
                                          suffixIcon: IconButton(
                                            icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off),
                                            onPressed: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
                                          ),
                                        ),
                                    validator: (val) => (val == null || val.length < 6) ? "Minimum 6 characters" : null,
                                  ),
                                  
                                  const SizedBox(height: 24),
                                  
                                  // Parolni qayta kiritish
                                  _buildLabel("Confirm Password"),
                                  const SizedBox(height: 8),
                                  TextFormField(
                                    controller: _confirmPasswordController,
                                    obscureText: !_isConfirmVisible,
                                    decoration: InputStyles.inputDecoration("Confirm new password")
                                        .copyWith(
                                          suffixIcon: IconButton(
                                            icon: Icon(_isConfirmVisible ? Icons.visibility : Icons.visibility_off),
                                            onPressed: () => setState(() => _isConfirmVisible = !_isConfirmVisible),
                                          ),
                                        ),
                                    validator: (val) {
                                      if (val == null || val.isEmpty) return "Please confirm your password";
                                      if (val != _passwordController.text) return "Passwords do not match";
                                      return null;
                                    },
                                  ),
                                  
                                  const SizedBox(height: 60),
                                  _buildSubmitButton(),
                                  const SizedBox(height: 24),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: AppFonts.light.copyWith(
        color: Appcolors.littersAndIcons,
        fontSize: 18,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  Widget _buildSubmitButton() {
    return Center(
      child: FilledButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            // Parolni saqlash API logikasi
            _showSuccessDialog();
          }
        },
        style: FilledButton.styleFrom(
          backgroundColor: Appcolors.mainGreen,
          fixedSize: const Size(220, 55),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          foregroundColor: Appcolors.littersAndIcons,
        ),
        child: Text("Reset Password", style: AppFonts.semiBold.copyWith(fontSize: 20)),
      ),
    );
  }

  // Parol muvaffaqiyatli o'zgarganda ko'rsatiladigan oyna
  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Icon(Icons.check_circle, color: Colors.green, size: 60),
        content: const Text(
          "Your password has been successfully reset. You can now log in with your new password.",
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Dialogni yopish
              Navigator.popUntil(context, (route) => route.isFirst); // Login sahifasiga qaytish
            },
            child: const Text("Go to Login"),
          ),
        ],
      ),
    );
  }
}