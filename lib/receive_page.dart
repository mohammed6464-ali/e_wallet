import 'package:flutter/material.dart';

class RequestMoneyPage extends StatelessWidget {
  const RequestMoneyPage({super.key});

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFF12131A);

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Request Money",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== Payer Name =====
            const Text("Payer Name",
                style: TextStyle(color: Colors.white54, fontSize: 14)),
            const SizedBox(height: 6),
            _InfoField(
              icon: Icons.person,
              text: "Aimal Naseem",
            ),
            const SizedBox(height: 18),

            // ===== Email Address =====
            const Text("Email Address",
                style: TextStyle(color: Colors.white54, fontSize: 14)),
            const SizedBox(height: 6),
            _InfoField(
              icon: Icons.email_outlined,
              text: "aimalnaseem@gmail.com",
            ),
            const SizedBox(height: 18),

            // ===== Description =====
            const Text("Description",
                style: TextStyle(color: Colors.white54, fontSize: 14)),
            const SizedBox(height: 6),
            _InfoField(
              icon: Icons.description_outlined,
              text: "Aimal Naseem",
            ),
            const SizedBox(height: 18),

            // ===== Date =====
            const Text("Monthly Due By",
                style: TextStyle(color: Colors.white54, fontSize: 14)),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Expanded(
                  child: _DateBox(text: "28"),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _DateBox(text: "09"),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _DateBox(text: "2000"),
                ),
              ],
            ),
            const SizedBox(height: 22),

            // ===== Amount =====
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.06),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text("Enter Your Amount",
                          style: TextStyle(color: Colors.white70)),
                      Text("Change Currency?",
                          style: TextStyle(color: Colors.redAccent)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "USD 26.00.00",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // ===== Button =====
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1663FF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {},
                child: const Text(
                  "Send Money",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ===== Reusable Info Field =====
class _InfoField extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoField({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.white.withOpacity(0.2)),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 22),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 16)),
        ],
      ),
    );
  }
}

/// ===== Date Box =====
class _DateBox extends StatelessWidget {
  final String text;

  const _DateBox({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.white.withOpacity(0.2)),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }
}
