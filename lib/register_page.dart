// ignore_for_file: unused_element_parameter, unused_import

import 'package:flutter/material.dart';
import 'package:flutter_application_wallet/bottom_navi.dart';
import 'package:flutter_application_wallet/home_page.dart';
import 'package:flutter_application_wallet/sign_in.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFF12131A);
    const primary = Color(0xFF1663FF);

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                onPressed: () {Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (_) => const SignIn()),
                      );},
              ),
              const SizedBox(height: 8),

              // Title
              const Text(
                'Sign Up',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 28),

              // Full Name
              const _FieldLabel('Full Name'),
              _UnderlineTextField(
                controller: _nameCtrl,
                hint: 'Aimal Naseem',
                icon: Icons.alternate_email_rounded,
              ),
              const SizedBox(height: 24),

              // Phone
              const _FieldLabel('Phone Number'),
              _UnderlineTextField(
                controller: _phoneCtrl,
                hint: '+000 00 00 000',
                icon: Icons.phone_outlined,
                keyboard: TextInputType.phone,
              ),
              const SizedBox(height: 24),

              // Email
              const _FieldLabel('Email Address'),
              _UnderlineTextField(
                controller: _emailCtrl,
                hint: 'aimalnaseem@gmail.com',
                icon: Icons.email_outlined,
                keyboard: TextInputType.emailAddress,
              ),
              const SizedBox(height: 24),

              // Password
              const _FieldLabel('Password'),
              _UnderlineTextField(
                controller: _passCtrl,
                hint: '●●●●●●●●',
                icon: Icons.lock_outline,
                obscure: _obscure,
                onToggleObscure: () => setState(() => _obscure = !_obscure),
              ),

              const Spacer(),

              // Sign Up button
              SizedBox(
                height: 64,
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w700),
                  ),
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (_) => const MainNavigationPage()),
                      );
                  },
                  child: const Text('Sign Up'),
                ),
              ),

              const SizedBox(height: 20),

              // Footer link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account. ',
                    style: TextStyle(color: Colors.white70),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (_) => const SignIn()),
                      );
                    },
                    child: const Text(
                      'Sign In',
                      style: TextStyle(
                        color: primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: MediaQuery.of(context).padding.bottom + 8),
            ],
          ),
        ),
      ),
    );
  }
}

/// Label فوق كل حقل
class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white70,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

/// TextField بشكل Underline + أيقونة + (زر إظهار/إخفاء للباسورد اختياري)
class _UnderlineTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final TextInputType? keyboard;
  final bool obscure;
  final VoidCallback? onToggleObscure;

  const _UnderlineTextField({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
    this.keyboard,
    this.obscure = false,
    this.onToggleObscure,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboard,
      obscureText: obscure,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.white70),
        suffixIcon: onToggleObscure == null
            ? null
            : IconButton(
                onPressed: onToggleObscure,
                icon: Icon(
                  obscure ? Icons.visibility : Icons.visibility_off,
                  color: Colors.white70,
                ),
              ),
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white70),
        filled: false,
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0x3DFFFFFF)), // أبيض شفاف
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF1663FF)),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
      ),
    );
  }
}
