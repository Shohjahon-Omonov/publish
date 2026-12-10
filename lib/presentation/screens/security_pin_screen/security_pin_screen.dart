import 'package:finance_tracker/assets_control/app_colors.dart';
import 'package:finance_tracker/assets_control/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SecurityPinScreen extends StatefulWidget {
  const SecurityPinScreen({super.key});

  @override
  State<SecurityPinScreen> createState() => _SecurityPinScreenState();
}

class _SecurityPinScreenState extends State<SecurityPinScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Har bir katak uchun alohida Controller
  final List<TextEditingController> _controllers = List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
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
                            'Security Pin',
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
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const SizedBox(height: 40),
                                  Text(
                                    "Enter the 4-digit code sent to your email address.",
                                    textAlign: TextAlign.center,
                                    style: AppFonts.light.copyWith(
                                      fontSize: 16,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                  const SizedBox(height: 48),
                                  
                                  // PIN kiritish katakchalari
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: List.generate(4, (index) => _buildPinBox(index)),
                                  ),
                                  
                                  const SizedBox(height: 48),
                                  _buildVerifyButton(),
                                  
                                  const SizedBox(height: 32),
                                  _buildResendCode(),
                                  
                                  const Spacer(), // Pastki qismda bo'sh joy qoldirish uchun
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

  // OTP uchun kvadrat katakcha
  Widget _buildPinBox(int index) {
    return SizedBox(
      width: 60,
      height: 65,
      child: TextFormField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        style: AppFonts.semiBold.copyWith(fontSize: 24, color: Appcolors.mainGreen),
        inputFormatters: [
          LengthLimitingTextInputFormatter(1), // Faqat 1 ta raqam
          FilteringTextInputFormatter.digitsOnly, // Faqat raqamlar
        ],
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.grey.shade300, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Appcolors.mainGreen, width: 2),
          ),
        ),
        onChanged: (value) {
          if (value.isNotEmpty && index < 3) {
            _focusNodes[index + 1].requestFocus(); // Keyingi katakka o'tish
          } else if (value.isEmpty && index > 0) {
            _focusNodes[index - 1].requestFocus(); // Orqaga qaytish
          }
        },
      ),
    );
  }

  Widget _buildVerifyButton() {
    return FilledButton(
      onPressed: () {
        String pin = _controllers.map((e) => e.text).join();
        if (pin.length == 4) {
          print("Kiritilgan PIN: $pin");
          // Tasdiqlash logikasi
        }
      },
      style: FilledButton.styleFrom(
        backgroundColor: Appcolors.mainGreen,
        fixedSize: const Size(220, 55),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        foregroundColor: Appcolors.littersAndIcons,
      ),
      child: Text("Verify", style: AppFonts.semiBold.copyWith(fontSize: 20)),
    );
  }

  Widget _buildResendCode() {
    return Column(
      children: [
        const Text("I didn't receive any code."),
        TextButton(
          onPressed: () {
            // Qayta yuborish logikasi
          },
          child: Text(
            "Resend Code",
            style: AppFonts.semiBold.copyWith(color: Appcolors.mainGreen),
          ),
        ),
      ],
    );
  }

  Widget _buildBackToLogin(BuildContext context) {
    return TextButton(
      onPressed: () => Navigator.pop(context),
      child: Text(
        "Back to Login",
        style: AppFonts.light.copyWith(
          color: Colors.grey,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}