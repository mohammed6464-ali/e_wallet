import 'package:flutter/material.dart';
import 'package:flutter_application_wallet/add_new_card.dart';

class MyCards extends StatelessWidget {
  const MyCards({super.key});

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF1663FF);

    return Scaffold(
      backgroundColor: const Color(0xFF12131A),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ===== Header =====
              Row(
                children: [
                  const Spacer(),
                  SizedBox(width: 35,),
                  const Text(
                    "My Cards",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  _roundIcon(icon: Icons.add, onTap: () {Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const AddNewCardPage()),
                      );}),
                ],
              ),
              const SizedBox(height: 24),

              // ===== Bank Card =====
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1C2541), Color(0xFF0E4B9B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.credit_card, color: Colors.white70, size: 32),
                    const Spacer(),
                    const Text(
                      "4562 1122 4595 7852",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Aimal Naseem",
                      style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text("Expiry Date", style: TextStyle(color: Colors.white54, fontSize: 12)),
                            SizedBox(height: 4),
                            Text("12/29", style: TextStyle(color: Colors.white, fontSize: 14)),
                          ],
                        ),
                        const SizedBox(width: 28),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text("CVV", style: TextStyle(color: Colors.white54, fontSize: 12)),
                            SizedBox(height: 4),
                            Text("698", style: TextStyle(color: Colors.white, fontSize: 14)),
                          ],
                        ),
                        const Spacer(),
                        Row(
                          children: [
                            Container(
                              width: 28,
                              height: 28,
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                            ),
                            Transform.translate(
                              offset: const Offset(-10, 0),
                              child: Container(
                                width: 28,
                                height: 28,
                                decoration: const BoxDecoration(
                                  color: Colors.orange,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // ===== Transactions =====
              const _TransactionItem(
                icon: Icons.apple,
                title: "Apple Store",
                subtitle: "Entertainment",
                amount: "- \$5,99",
                amountColor: Colors.white,
              ),
              _divider(),
              const _TransactionItem(
                icon: Icons.music_note,
                title: "Spotify",
                subtitle: "Music",
                amount: "- \$12,99",
                amountColor: Colors.white,
              ),
              _divider(),
              const _TransactionItem(
                icon: Icons.shopping_bag,
                title: "Grocery",
                subtitle: "Shopping",
                amount: "- \$88",
                amountColor: Colors.white,
              ),

              const SizedBox(height: 28),

              // ===== Spending Limit =====
              const Text(
                "Monthly spending limit",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white.withOpacity(0.06),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Amount: \$8,545.00",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    const SizedBox(height: 12),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        trackHeight: 6,
                        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
                        overlayShape: SliderComponentShape.noOverlay,
                      ),
                      child: Slider(
                        value: 4600,
                        min: 0,
                        max: 10000,
                        activeColor: primary,
                        inactiveColor: Colors.white24,
                        onChanged: (v) {},
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text("\$0", style: TextStyle(color: Colors.white54)),
                        Text("\$4,600", style: TextStyle(color: Colors.white54)),
                        Text("\$10,000", style: TextStyle(color: Colors.white54)),
                      ],
                    ),
                  ],
                ),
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

  static Widget _divider() {
    return Divider(color: Colors.white.withOpacity(0.08), height: 1);
  }
}

class _TransactionItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String amount;
  final Color amountColor;

  const _TransactionItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.amountColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(color: Colors.white10, shape: BoxShape.circle),
            child: Icon(icon, color: Colors.white, size: 26),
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
            amount,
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
