import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class LoanPage extends StatelessWidget {
  const LoanPage({super.key});

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFF12131A);
    const primary = Color(0xFF1663FF);

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             AppBar(
  backgroundColor: Colors.transparent,
  elevation: 0,
  centerTitle: true, // يخلي العنوان في النص
  leading: IconButton(
    icon: const Icon(Icons.arrow_back, color: Colors.white),
    onPressed: () => Navigator.pop(context),
  ),
  title: const Text(
    "Category Chart",
    style: TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.w700,
    ),
  ),
),
const SizedBox(height: 20),


              // ===== Pie Chart =====
              SizedBox(
                height: 220,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    PieChart(
                      PieChartData(
                        startDegreeOffset: -90,
                        sectionsSpace: 4,
                        centerSpaceRadius: 70,
                        sections: [
                          PieChartSectionData(
                            value: 30,
                            color: Colors.pinkAccent,
                            radius: 14,
                          ),
                          PieChartSectionData(
                            value: 15,
                            color: Colors.purpleAccent,
                            radius: 14,
                          ),
                          PieChartSectionData(
                            value: 10,
                            color: Colors.tealAccent.shade400,
                            radius: 14,
                          ),
                          PieChartSectionData(
                            value: 15,
                            color: Colors.deepPurpleAccent,
                            radius: 14,
                          ),
                          PieChartSectionData(
                            value: 10,
                            color: Colors.orangeAccent,
                            radius: 14,
                          ),
                          PieChartSectionData(
                            value: 20,
                            color: Colors.lightGreenAccent.shade400,
                            radius: 14,
                          ),
                        ],
                      ),
                    ),
                    const Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "55%",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Transaction",
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ],
                    )
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ===== Legend =====
              Wrap(
                spacing: 20,
                runSpacing: 12,
                children: const [
                  _LegendItem(color: Colors.orangeAccent, text: "Transaction"),
                  _LegendItem(color: Colors.tealAccent, text: "Transfer"),
                  _LegendItem(color: Colors.deepPurpleAccent, text: "Travel"),
                  _LegendItem(color: Colors.pinkAccent, text: "Food"),
                  _LegendItem(color: Colors.amber, text: "Shopping"),
                  _LegendItem(color: Colors.lightGreenAccent, text: "Car"),
                ],
              ),

              const SizedBox(height: 30),

              // ===== Transaction History Header =====
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      "Transaction History",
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
                      "See All",
                      style: TextStyle(
                        color: primary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // ===== Transactions Today =====
              const Text("Today",
                  style: TextStyle(color: Colors.white54, fontSize: 14)),
              const SizedBox(height: 8),
              _TxItem(
                  icon: Icons.apple,
                  title: "Apple Store",
                  subtitle: "Entertainment",
                  amount: "- \$5,99"),
              _TxItem(
                  icon: Icons.music_note,
                  title: "Spotify",
                  subtitle: "Music",
                  amount: "- \$12,99"),

              const SizedBox(height: 18),

              // ===== Last 7 Days =====
              const Text("Last 7 Day",
                  style: TextStyle(color: Colors.white54, fontSize: 14)),
              const SizedBox(height: 8),
              _TxItem(
                  icon: Icons.music_note,
                  title: "Spotify",
                  subtitle: "Music",
                  amount: "- \$12,99"),
            ],
          ),
        ),
      ),
    );
  }
}

/// ===== Legend Item =====
class _LegendItem extends StatelessWidget {
  final Color color;
  final String text;

  const _LegendItem({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(color: Colors.white, fontSize: 14)),
      ],
    );
  }
}

/// ===== Transaction Item =====
class _TxItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String amount;

  const _TxItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(subtitle,
                    style:
                        const TextStyle(color: Colors.white54, fontSize: 13)),
              ],
            ),
          ),
          Text(amount,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
