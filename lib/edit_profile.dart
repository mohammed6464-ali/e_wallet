// ignore_for_file: unused_element_parameter, unused_field

import 'package:flutter/material.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  static const Color bg = Color(0xFF12131A);
  static const Color primary = Color(0xFF1663FF);

  final _nameCtrl = TextEditingController(text: 'Aimal Naseem');
  final _emailCtrl = TextEditingController(text: 'aimalnaseem@gmail.com');
  final _phoneCtrl = TextEditingController(text: '+000 00 00 000');

  final List<String> _months = const [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  String _month = 'September';
  final _dayCtrl = TextEditingController(text: '28');
  final _yearCtrl = TextEditingController(text: '2000');

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _dayCtrl.dispose();
    _yearCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ===== Header =====
              Row(
                children: [
                  _roundIcon(
                    icon: Icons.arrow_back,
                    onTap: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  const Text(
                    'Edit Profile',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  _roundIcon(icon: Icons.person_outline, onTap: () {}),
                ],
              ),

              const SizedBox(height: 24),

              // ===== Avatar + Name + Role =====
              Column(
                children: const [
                  CircleAvatar(
                    radius: 42,
                    backgroundImage: AssetImage('assets/img/profile.png'),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Aimal Naseem',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 22,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Senior Designer',
                    style: TextStyle(color: Colors.white60, fontSize: 14),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // ===== Full Name =====
              const _FieldLabel('Full Name'),
              _UnderlinedTextField(
                controller: _nameCtrl,
                hint: 'Full name',
                prefixIcon: Icons.person_outline,
                keyboardType: TextInputType.name,
              ),
              const SizedBox(height: 16),

              // ===== Email =====
              const _FieldLabel('Email Address'),
              _UnderlinedTextField(
                controller: _emailCtrl,
                hint: 'email@example.com',
                prefixIcon: Icons.mail_outline,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),

              // ===== Phone =====
              const _FieldLabel('Phone Number'),
              _UnderlinedTextField(
                controller: _phoneCtrl,
                hint: '+000 00 00 000',
                prefixIcon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),

              // ===== Birth Date =====
              const _FieldLabel('Birth Date'),
              const SizedBox(height: 8),
              Row(
                children: [
                  // Day
                  Expanded(
                    child: _UnderlinedTextField(
                      controller: _dayCtrl,
                      hint: 'DD',
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Month (Dropdown)
                  Expanded(
                    flex: 2,
                    child: _UnderlinedDropdown<String>(
                      value: _month,
                      items: _months,
                      itemBuilder: (m) => DropdownMenuItem(
                        value: m,
                        child: Text(
                          m,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      onChanged: (v) => setState(() => _month = v!),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Year
                  Expanded(
                    child: _UnderlinedTextField(
                      controller: _yearCtrl,
                      hint: 'YYYY',
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // Joined text
              const Center(
                child: Text(
                  'Joined 28 Jun 2025',
                  style: TextStyle(color: Colors.white54, fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      ),
      // (اختياري) زر حفظ ثابت
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _saveProfile,
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        label: const Text('Save'),
        //icon: const Icon(Icons.done),
      ),
    );
  }

  void _saveProfile() {
    // هنا تقدر تبعت القيم لسيرفر/لوكال ستورج
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Profile saved')));
  }

  // ===== Helpers =====
  static Widget _roundIcon({required IconData icon, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.06),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }
}

/// ===== Widgets مشتركة =====

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(color: Colors.white60, fontSize: 14),
    );
  }
}

class _UnderlinedTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData? prefixIcon;
  final TextInputType? keyboardType;
  final TextAlign textAlign;

  const _UnderlinedTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.prefixIcon,
    this.keyboardType,
    this.textAlign = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      textAlign: textAlign,
      style: const TextStyle(color: Colors.white, fontSize: 16),
      cursorColor: Colors.white70,
      decoration: InputDecoration(
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: Colors.white60, size: 20)
            : null,
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white38),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white24, width: 1),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white70, width: 1.2),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
      ),
    );
  }
}

class _UnderlinedDropdown<T> extends StatelessWidget {
  final T value;
  final List<T> items;
  final DropdownMenuItem<T> Function(T) itemBuilder;
  final ValueChanged<T?> onChanged;

  const _UnderlinedDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.itemBuilder,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: const InputDecoration(
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white24, width: 1),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white70, width: 1.2),
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          iconEnabledColor: Colors.white70,
          dropdownColor: const Color(0xFF1B1C23),
          isExpanded: true,
          style: const TextStyle(color: Colors.white, fontSize: 16),
          items: items.map(itemBuilder).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
