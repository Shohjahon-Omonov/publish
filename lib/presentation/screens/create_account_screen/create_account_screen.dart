import 'package:finance_tracker/assets_control/app_colors.dart';
import 'package:finance_tracker/assets_control/app_fonts.dart';
import 'package:finance_tracker/presentation/widgets/input_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneNumberController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _userNameController.dispose();
    _emailController.dispose();
    _phoneNumberController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.mainGreen, // SafeArea tepasi yashil bo'lishi uchun
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
          return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight, // Ekran bo'yi bilan tenglashtirish
                ),
                child: Container(
                  color: Appcolors.mainGreen,
                    child: Column(
                      children: [
                      const SizedBox(height: 20),
                        Center(
                          child: Text(
                            'Create Account',
                            style: AppFonts.semiBold.copyWith(
                              fontSize: 30,
                              color: Appcolors.littersAndIcons,
                            ),
                          ),
                        ),
                      const SizedBox(height: 32),
                      Container(
                        padding: const EdgeInsets.all(16),
                        width: double.infinity,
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
                              const SizedBox(height: 20),
                                  _buildLabel('Full Name'),
                                  TextFormField(
                                    controller: _userNameController,
                                validator: (val) => val!.isEmpty ? "Ism kiriting" : null,
                                decoration: InputStyles.inputDecoration('Eshaboyev Teshaboy'),
                              ),
                              const SizedBox(height: 20),
                              _buildLabel('Email'),
                              TextFormField(
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress, // Email uchun klaviatura
                                validator: (val) => !val!.contains("@") ? "Email xato" : null,
                                decoration: InputStyles.inputDecoration('enteryouremail@gmail.com'),
                                    ),
                              const SizedBox(height: 20),
                              _buildLabel('Phone Number'),
                              TextFormField(
                                controller: _phoneNumberController,
                                keyboardType: TextInputType.phone, // Raqamli klaviatura
                                decoration: InputStyles.inputDecoration('+998 999 999 99'),
                              ),
                              const SizedBox(height: 20),
                              _buildLabel('Password'),
                              TextFormField(
                                controller: _passwordController,
                                obscureText: true, // Parolni yashirish
                                validator: (val) => val!.length < 6 ? "Kamida 6 ta belgi" : null,
                                decoration: InputStyles.inputDecoration('password'),
                                  ),
                              const SizedBox(height: 20),
                                  _buildLabel('Confirm Password'),
                                  TextFormField(
                                    controller: _confirmPasswordController,
                                obscureText: true, // Parolni yashirish
                                validator: (val) {
                                  if (val != _passwordController.text) return "Parollar mos kelmadi";
                                  return null;
                                },
                                decoration: InputStyles.inputDecoration('Confirm password'),
                              ),
                              const SizedBox(height: 64),
                              _buildButton(),
                              const SizedBox(height: 32),
                              _buildLoginRow(),
                                    ],
                                  ),
                        ),
                              ),
                    ],
                          ),
                        ),
                  ),
            );
          },
                ),
              ),
          );
  }

  // Row qismini alohida widgetga chiqardim (tozaroq ko'rinishi uchun)
  Widget _buildLoginRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Already have an account?'),
        TextButton(
        onPressed: () {
            // Navigator.push... Login sahifasiga
          },
          child: const Text('Login'),
        ),
      ],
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

  Widget _buildButton() {
    return Center(
      child: FilledButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            // Login logikasi
          }
        },
        style: FilledButton.styleFrom(
          backgroundColor: Appcolors.mainGreen,
          fixedSize: const Size(220, 50),
          textStyle: AppFonts.semiBold.copyWith(
            fontSize: 22,
            color: Appcolors.littersAndIcons,
          ),
          foregroundColor: Appcolors.littersAndIcons,
        ),
        child: const Text("Create"),
      ),
    );
  }
}

