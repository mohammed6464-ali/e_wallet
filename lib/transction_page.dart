// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';

class TransactionHistoryPage extends StatelessWidget {
  const TransactionHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFF12131A);
    const primary = Color(0xFF1663FF);

    final items = <_Tx>[
      _Tx(icon: Icons.apple,           title: 'Apple Store',    subtitle: 'Entertainment', amountText: '- \$5,99',  amountColor: Colors.white),
      _Tx(icon: Icons.music_note,      title: 'Spotify',        subtitle: 'Music',         amountText: '- \$12,99', amountColor: Colors.white),
      _Tx(icon: Icons.south_west,      title: 'Money Transfer', subtitle: 'Transaction',   amountText: '\$300',     amountColor: Colors.white),
      _Tx(icon: Icons.shopping_bag,    title: 'Grocery',        subtitle: 'Shopping',      amountText: '- \$ 88',   amountColor: Colors.white),
      _Tx(icon: Icons.live_tv,         title: 'Apple Store',    subtitle: 'Entertainment', amountText: '- \$5,99',  amountColor: Colors.white), // بديل لنتفلكس
      _Tx(icon: Icons.music_note,      title: 'Spotify',        subtitle: 'Music',         amountText: '- \$12,99', amountColor: Colors.white),
      _Tx(icon: Icons.south_west,      title: 'Money Transfer', subtitle: 'Transaction',   amountText: '\$300',     amountColor: Colors.white),
      _Tx(icon: Icons.music_note,      title: 'Spotify',        subtitle: 'Music',         amountText: '- \$12,99', amountColor: Colors.white),
    ];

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
                  _roundIcon(icon: Icons.arrow_back, onTap: () => Navigator.pop(context)),
                  const Spacer(),
                  const Text(
                    'Transaction History',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  _roundIcon(icon: Icons.history, onTap: () {}),
                ],
              ),
              const SizedBox(height: 22),

              // ===== Today + See All =====
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Today',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: const Text(
                      'See All',
                      style: TextStyle(
                        color: Color(0xFF1663FF),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // ===== List =====
              ...List.generate(items.length, (i) {
                final it = items[i];
                return Column(
                  children: [
                    _TxTile(tx: it),
                    if (i != items.length - 1)
                      Divider(color: Colors.white.withOpacity(0.06), height: 1),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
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

class _Tx {
  final IconData icon;
  final String title;
  final String subtitle;
  final String amountText;
  final Color amountColor;

  const _Tx({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.amountText,
    required this.amountColor,
  });
}

class _TxTile extends StatelessWidget {
  final _Tx tx;
  const _TxTile({required this.tx});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.06),
              shape: BoxShape.circle,
            ),
            child: Icon(tx.icon, color: Colors.white, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tx.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tx.subtitle,
                  style: const TextStyle(
                    color: Colors.white54,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Text(
            tx.amountText,
            style: TextStyle(
              color: tx.amountColor,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
