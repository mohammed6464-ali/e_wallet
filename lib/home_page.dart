// ignore_for_file: unused_element_parameter

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_application_wallet/loan_page.dart';
import 'package:flutter_application_wallet/receive_page.dart';
import 'package:flutter_application_wallet/sent_mony_page.dart';
import 'package:flutter_application_wallet/top_up_page.dart';
import 'package:flutter_application_wallet/transction_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== Header =====
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 24,
                  backgroundImage: AssetImage('assets/img/profile.png'),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome back,',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Aimal Naseem',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                _roundIcon(
                  icon: Icons.search,
                  onTap: () {},
                ),
              ],
            ),

            const SizedBox(height: 18),

            // ===== Card =====
            const _BankCard(
              name: 'Aimal Naseem',
              number: '4562 1122 4595 7852',
              expiry: '12/29',
              cvv: '698',
            ),

            const SizedBox(height: 18),

            // ===== Quick Actions =====
            Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    _QuickAction(
      icon: Icons.north_east,
      label: 'Sent',
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SendMoneyPage()),
        );
      },
    ),
    _QuickAction(
      icon: Icons.south_west,
      label: 'Receive',
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const RequestMoneyPage()), // لسه هتعملها
        );
      },
    ),
    _QuickAction(
      icon: Icons.attach_money,
      label: 'Loan',
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const LoanPage()), // لسه هتعملها
        );
      },
    ),
    _QuickAction(
      icon: Icons.upload_rounded,
      label: 'Topup',
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const TopUpPage()), // لسه هتعملها
        );
      },
    ),
  ],
),


            const SizedBox(height: 22),

            // ===== Transactions Header =====
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Transaction',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
                TextButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const TransactionHistoryPage()),
    );
  },
  child: const Text(
    'Sell All',
    style: TextStyle(
      color: Color(0xFF1663FF),
      fontWeight: FontWeight.w600,
    ),
  ),
),

              ],
            ),
            const SizedBox(height: 12),

            // ===== Transactions List =====
            const _TransactionItem(
              leadingIcon: Icons.apple,
              iconBg: Colors.white10,
              title: 'Apple Store',
              subtitle: 'Entertainment',
              amountText: '- \$5,99',
              amountColor: Colors.white,
            ),
            const _Divider(),
            const _TransactionItem(
              leadingIcon: Icons.spatial_audio_off_rounded,
              iconBg: Colors.white10,
              title: 'Spotify',
              subtitle: 'Music',
              amountText: '- \$12,99',
              amountColor: Colors.white,
            ),
            const _Divider(),
            const _TransactionItem(
              leadingIcon: Icons.south_west,
              iconBg: Colors.white10,
              title: 'Money Transfer',
              subtitle: 'Transaction',
              amountText: '\$300',
              amountColor: Color(0xFF1663FF),
            ),
            const _Divider(),
            const _TransactionItem(
              leadingIcon: Icons.shopping_bag_outlined,
              iconBg: Colors.white10,
              title: 'Grocery',
              subtitle: 'Market',
              amountText: '- \$88',
              amountColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }

  static Widget _roundIcon({required IconData icon, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.06),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }
}

/// =====================
///   SHARED WIDGETS
/// =====================

class _BankCard extends StatelessWidget {
  final String name;
  final String number;
  final String expiry;
  final String cvv;

  const _BankCard({
    required this.name,
    required this.number,
    required this.expiry,
    required this.cvv,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 210,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFF1C2541), Color(0xFF0E4B9B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Stack(
        children: [
          const Positioned(
            right: 12,
            top: 12,
            child: Icon(Icons.settings_input_antenna_rounded, color: Colors.white38),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white.withOpacity(.06),
                ),
                padding: const EdgeInsets.all(8),
                child: const Icon(Icons.credit_card, color: Colors.white70),
              ),
              const Spacer(),
              
              Text(
                number,
                style: const TextStyle(
                  letterSpacing: 2,
                  fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                name,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Expiry Date', style: TextStyle(color: Colors.white.withOpacity(.8), fontSize: 12)),
                      const SizedBox(height: 6),
                      Text(expiry, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(width: 28),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('CVV', style: TextStyle(color: Colors.white.withOpacity(.8), fontSize: 12)),
                      const SizedBox(height: 6),
                      Text(cvv, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: const BoxDecoration(color: Color(0xFFFF3A3A), shape: BoxShape.circle),
                      ),
                      Transform.translate(
                        offset: const Offset(-10, 0),
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: const BoxDecoration(color: Color(0xFFFFB600), shape: BoxShape.circle),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const _QuickAction({required this.icon, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          ClipOval(
            child: Container(
              width: 78,
              height: 78,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.06),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 30, color: Colors.white),
            ),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 14)),
        ],
      ),
    );
  }
}


class _TransactionItem extends StatelessWidget {
  final IconData leadingIcon;
  final Color iconBg;
  final String title;
  final String subtitle;
  final String amountText;
  final Color amountColor;

  const _TransactionItem({
    required this.leadingIcon,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    required this.amountText,
    required this.amountColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
            child: Icon(leadingIcon, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w600, fontSize: 18)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 14)),
              ],
            ),
          ),
          Text(
            amountText,
            style: TextStyle(
              color: amountColor,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Divider(color: Colors.white.withOpacity(0.08), height: 1);
  }
}
