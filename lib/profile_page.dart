// ignore_for_file: unused_local_variable, unused_element_parameter

import 'package:flutter/material.dart';
import 'package:flutter_application_wallet/edit_profile.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFF12131A);
    const dividerColor = Color(0x14FFFFFF); // أبيض شفاف خفيف
    const textPrimary = Colors.white;
    const textSecondary = Colors.white70;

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
                    'Profile',
                    style: TextStyle(
                      color: textPrimary,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  _roundIcon(
                    icon: Icons.manage_accounts_outlined,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const EditProfilePage()),
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // ===== Avatar + Name =====
              Row(
                children: [
                  const CircleAvatar(
                    radius: 32,
                    backgroundImage: AssetImage('assets/img/profile.png'),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Aimal Naseem',
                          style: TextStyle(
                            color: textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Senior Designer',
                          style: TextStyle(
                            color: textSecondary,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),
              const _SectionDivider(),

              // ===== List Items =====
              _ProfileTile(
                icon: Icons.person_outline,
                title: 'Personal Information',
                onTap: () {},
              ),
              const _Hairline(dividerColor: dividerColor),

              _ProfileTile(
                icon: Icons.account_balance_wallet_outlined,
                title: 'Payment Preferences',
                onTap: () {},
              ),
              const _Hairline(dividerColor: dividerColor),

              _ProfileTile(
                icon: Icons.credit_card,
                title: 'Banks and Cards',
                onTap: () {},
              ),
              const _Hairline(dividerColor: dividerColor),

              _ProfileTile(
                icon: Icons.notifications_none,
                title: 'Notifications',
                trailing: _Badge(text: '2'),
                onTap: () {},
              ),
              const _Hairline(dividerColor: dividerColor),

              _ProfileTile(
                icon: Icons.chat_bubble_outline,
                title: 'Message Center',
                onTap: () {},
              ),
              const _Hairline(dividerColor: dividerColor),

              _ProfileTile(
                icon: Icons.place_outlined,
                title: 'Address',
                onTap: () {},
              ),
              const _Hairline(dividerColor: dividerColor),

              _ProfileTile(
                icon: Icons.settings_outlined,
                title: 'Settings',
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }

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

/// ===== Widgets مساعدة =====

class _SectionDivider extends StatelessWidget {
  const _SectionDivider();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        SizedBox(height: 6),
        Divider(color: Color(0x14FFFFFF), height: 1),
        SizedBox(height: 6),
      ],
    );
  }
}

class _Hairline extends StatelessWidget {
  final Color dividerColor;
  const _Hairline({required this.dividerColor});

  @override
  Widget build(BuildContext context) {
    return Divider(color: dividerColor, height: 1);
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _ProfileTile({
    super.key,
    required this.icon,
    required this.title,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const iconBg = Colors.white24;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.06),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white70, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: trailing ??
          const Icon(Icons.chevron_right, color: Colors.white54, size: 22),
      onTap: onTap,
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  const _Badge({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
          decoration: BoxDecoration(
            color: const Color(0xFFE53935),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(width: 8),
        const Icon(Icons.chevron_right, color: Colors.white54, size: 22),
      ],
    );
  }
}
