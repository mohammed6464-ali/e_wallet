import 'package:flutter/material.dart';
import 'package:flutter_application_wallet/profile_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool biometricEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF12131A),
      body: SafeArea(
        child: Column(
          children: [
            // ===== Header =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  const Spacer(),
                  SizedBox(width: 35),
                  const Text(
                    "Settings",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  //_roundIcon(icon: Icons.qr_code_scanner, onTap: () {}),
                  _roundIcon(icon: Icons.logout_outlined, onTap: () {}),
                ],
              ),
            ),

            const Divider(color: Colors.white12, height: 1),

            // ===== Content =====
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                children: [
                  const SizedBox(height: 10),
                  const Text(
                    "General",
                    style: TextStyle(color: Colors.white54, fontSize: 14),
                  ),
                  const SizedBox(height: 8),

                  _settingsTile(
                    title: "Language",
                    trailing: const Text(
                      "English",
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                    onTap: () {},
                  ),
                  _divider(),
                  _settingsTile(
                    title: "My Profile",
                    onTap: () {
                      // داخل SettingsPage في onTap:
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ProfilePage()),
                      );
                    },
                  ),
                  _divider(),
                  _settingsTile(title: "Contact Us", onTap: () {}),

                  const SizedBox(height: 22),
                  const Text(
                    "Security",
                    style: TextStyle(color: Colors.white54, fontSize: 14),
                  ),
                  const SizedBox(height: 8),

                  _settingsTile(title: "Change Password", onTap: () {}),
                  _divider(),
                  _settingsTile(title: "Privacy Policy", onTap: () {}),

                  const SizedBox(height: 22),
                  const Text(
                    "Choose what data you share with us",
                    style: TextStyle(color: Colors.white54, fontSize: 14),
                  ),
                  const SizedBox(height: 12),

                  // Biometric Switch
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Biometric",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Switch(
                        value: biometricEnabled,
                        activeColor: const Color(0xFF1663FF),
                        onChanged: (val) {
                          setState(() {
                            biometricEnabled = val;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _settingsTile({
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      title: Text(
        title,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
      trailing:
          trailing ??
          const Icon(Icons.chevron_right, color: Colors.white54, size: 22),
      onTap: onTap,
    );
  }

  static Widget _divider() {
    return Divider(color: Colors.white.withOpacity(0.08), height: 1);
  }

  static Widget _roundIcon({required IconData icon, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.06),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }
}
