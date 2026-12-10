import 'package:finance_tracker/assets_control/app_colors.dart';
import 'package:finance_tracker/assets_control/app_fonts.dart';
import 'package:finance_tracker/assets_control/app_image.dart';
import 'package:finance_tracker/presentation/screens/home_screen/home_screen.dart';
import 'package:finance_tracker/presentation/widgets/input_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>(); // Form uchun key
  final _userController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _userController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Appcolors.mainGreen,
      body: SingleChildScrollView(
        // Expanded o'rniga LayoutBuilder yoki Column ishlatamiz
        child: Column(
          children: [
            Container(
              height: size.height * 0.2, // Ekran balandligining 20% qismi
              alignment: Alignment.center,
              child: Text(
                'Welcome',
                style: AppFonts.semiBold.copyWith(
                  fontSize: 30,
                  color: Appcolors.littersAndIcons,
                ),
              ),
            ),
            Container(
              constraints: BoxConstraints(
                minHeight: size.height * 0.8, // Qolgan 80% qism
              ),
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
                    _buildLabel("Username or Email"),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _userController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputStyles.inputDecoration(
                        "Enter your email",
                      ),
                      validator: (value) => value!.isEmpty ? "Required" : null,
                    ),
                    const SizedBox(height: 24),
                    _buildLabel("Password"),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: !_isPasswordVisible,
                      decoration:
                          InputStyles.inputDecoration(
                            "Enter your password",
                          ).copyWith(
                            suffixIcon: IconButton(
                              icon: Icon(
                                _isPasswordVisible
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              onPressed: () => setState(
                                () => _isPasswordVisible = !_isPasswordVisible,
                              ),
                            ),
                          ),
                      validator: (value) =>
                          value!.length < 6 ? "Too short" : null,
                    ),
                    const SizedBox(height: 40),
                    _buildLoginButton(),
                    _buildForgotPassword(),
                    _buildSignUpButton(),
                    const SizedBox(height: 24),
                    const Center(child: Text('or sign up with')),
                    const SizedBox(height: 16),
                    _buildSocialLogins(),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Yordamchi metodlar kodni o'qishni osonlashtiradi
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

  Widget _buildLoginButton() {
    return Center(
      child: FilledButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
              (context) => false,
            );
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
        child: const Text("Login"),
      ),
    );
  }

  Widget _buildSocialLogins() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        InkWell(
          onTap: () {},
          child: SvgPicture.asset(AppImage.registerFacebook),
        ),
        const SizedBox(width: 20),
        InkWell(onTap: () {}, child: SvgPicture.asset(AppImage.registerGoogle)),
      ],
    );
  }

  Widget _buildForgotPassword() {
    return Center(
      child: TextButton(
        onPressed: () {},
        child: const Text("Forgot Password?"),
      ),
    );
  }

  Widget _buildSignUpButton() {
    return Center(
      child: FilledButton(
        onPressed: () {},
        style: FilledButton.styleFrom(
          backgroundColor: Appcolors.lightGreen,
          fixedSize: const Size(220, 50),
          textStyle: AppFonts.semiBold.copyWith(fontSize: 22),
          foregroundColor: Appcolors.littersAndIcons,
        ),
        child: const Text('Sign up'),
      ),
    );
  }
}
