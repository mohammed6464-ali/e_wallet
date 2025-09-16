import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class StatisticsPage extends StatelessWidget {
  const StatisticsPage({super.key});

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
                    "Statistics",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  _roundIcon(icon: Icons.notifications_none, onTap: () {}),
                ],
              ),
              const SizedBox(height: 24),

              // ===== Balance =====
              const Center(
                child: Column(
                  children: [
                    Text(
                      "Current Balance",
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "\$8,545.00",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // ===== Line Chart =====
              SizedBox(
                height: 220,
                child: LineChart(
                  LineChartData(
                    backgroundColor: Colors.transparent,
                    gridData: FlGridData(show: false),
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 1, // ✅ يظهر كل شهر مرة واحدة فقط
                          reservedSize: 30,
                          getTitlesWidget: (value, meta) {
                            const months = ["Oct", "Nov", "Dec", "Jan", "Feb", "Mar"];
                            if (value.toInt() >= 0 && value.toInt() < months.length) {
                              return Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Text(
                                  months[value.toInt()],
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                              );
                            }
                            return const SizedBox();
                          },
                        ),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    minX: 0,
                    maxX: 5,
                    minY: 0,
                    maxY: 6,
                    lineBarsData: [
                      LineChartBarData(
                        spots: const [
                          FlSpot(0, 2),
                          FlSpot(1, 3),
                          FlSpot(2, 1.5),
                          FlSpot(3, 4),
                          FlSpot(4, 3.5),
                          FlSpot(5, 5),
                        ],
                        isCurved: true,
                        color: primary,
                        barWidth: 3,
                        dotData: FlDotData(show: true),
                        belowBarData: BarAreaData(
                          show: true,
                          gradient: LinearGradient(
                            colors: [primary.withOpacity(0.2), Colors.transparent],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // ===== Transactions Header =====
              Row(
                children: const [
                  Expanded(
                    child: Text(
                      'Transaction',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Text(
                    'Sell All',
                    style: TextStyle(color: primary, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // ===== Transactions List =====
              const _TransactionItem(
                leadingIcon: Icons.apple,
                title: 'Apple Store',
                subtitle: 'Entertainment',
                amountText: '- \$5,99',
                amountColor: Colors.white,
              ),
              _divider(),
              const _TransactionItem(
                leadingIcon: Icons.music_note,
                title: 'Spotify',
                subtitle: 'Music',
                amountText: '- \$12,99',
                amountColor: Colors.white,
              ),
              _divider(),
              const _TransactionItem(
                leadingIcon: Icons.south_west,
                title: 'Money Transfer',
                subtitle: 'Transaction',
                amountText: '\$300',
                amountColor: primary,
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
  final IconData leadingIcon;
  final String title;
  final String subtitle;
  final String amountText;
  final Color amountColor;

  const _TransactionItem({
    required this.leadingIcon,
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
            decoration: const BoxDecoration(color: Colors.white10, shape: BoxShape.circle),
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
