import 'package:finance_tracker/assets_control/app_colors.dart';
import 'package:finance_tracker/assets_control/app_fonts.dart';
import 'package:finance_tracker/presentation/widgets/input_styles.dart';
import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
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
                child: IntrinsicHeight( // <--- 1. BU MUHIM: Expanded ishlashi uchun kerak
                child: Container(
                  color: Appcolors.mainGreen,
                  child: Column(
                    children: [
                        const SizedBox(height: 40), // Sarlavha tepasidan joy
                      Center(
                        child: Text(
                          'Forgot Password',
                          style: AppFonts.semiBold.copyWith(
                            fontSize: 30,
                            color: Appcolors.littersAndIcons,
                          ),
                        ),
                      ),
                        const SizedBox(height: 32),

                        // 2. Expanded oq containerni pastgacha cho'zadi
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
                                "Don't worry! Enter your email address below and we will send you a code to reset your password.",
                                style: AppFonts.light.copyWith(
                                  fontSize: 16,
                                  color: Colors.grey[700],
                                ),
                              ),
                              const SizedBox(height: 40),
                              _buildLabel("Email Address"),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                decoration: InputStyles.inputDecoration(
                                  "enteryouremail@gmail.com",
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty)
                                    return "Email is required";
                                  if (!value.contains("@"))
                                    return "Invalid email format";
                                  return null;
                                },
                              ),
                              const SizedBox(height: 60),
                              _buildSubmitButton(),
                              const SizedBox(height: 32),
                              _buildBackToLogin(context),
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
            // Parolni tiklash logikasi (masalan, API chaqiruvi)
          }
        },
        style: FilledButton.styleFrom(
          backgroundColor: Appcolors.mainGreen,
          fixedSize: const Size(220, 55),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          foregroundColor: Appcolors.littersAndIcons,
        ),
        child: Text(
          "Continue",
          style: AppFonts.semiBold.copyWith(fontSize: 20),
        ),
      ),
    );
  }

  Widget _buildBackToLogin(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Remember password? "),
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Text(
            "Login",
            style: AppFonts.semiBold.copyWith(
              color: Appcolors.mainGreen,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}

