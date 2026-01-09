import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/advisory_provider.dart';
import '../widgets/card_wrapper.dart';
import '../widgets/stat_widget.dart';
import 'payment_screen.dart';
import 'advisory_detail_screen.dart';

class AdvisoryListScreen extends StatelessWidget {
  const AdvisoryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AdvisoryProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Intraday Tips"),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.trending_up),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 🔹 MARKET OVERVIEW
          cardWrapper(
            child: Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    StatWidget(
                        title: "Market", value: "Bullish 📈", color: Colors.green),
                    StatWidget(title: "Active Calls", value: "12", color: Colors.blue),
                    StatWidget(title: "Accuracy", value: "78%", color: Colors.black),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.info_outline, size: 18, color: Colors.green),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          "Market showing strong momentum with healthy volumes.",
                          style: TextStyle(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // 🔹 ADVISORY CARD
          cardWrapper(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Raymond Ltd",
                      style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Container(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        "INTRADAY",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),
                const Text(
                  "Breakout • Moderate Risk",
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    _InfoMini(title: "Entry", value: "420–435"),
                    _InfoMini(title: "Target", value: "456"),
                    _InfoMini(title: "SL", value: "410"),
                  ],
                ),

                const Divider(height: 24),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => provider.isUnlocked
                              ? const AdvisoryDetailScreen()
                              : const PaymentScreen(),
                        ),
                      );
                    },
                    child: Text(
                      provider.isUnlocked
                          ? "View Full Advisory"
                          : "Unlock Advisory • ₹299",
                      style: const TextStyle(fontSize: 15),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Small inline widget to keep UI dense
class _InfoMini extends StatelessWidget {
  final String title;
  final String value;

  const _InfoMini({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
