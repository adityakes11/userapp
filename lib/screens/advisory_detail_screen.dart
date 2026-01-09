import 'package:flutter/material.dart';
import '../widgets/card_wrapper.dart';
import '../widgets/stat_widget.dart';
import '../widgets/info_row.dart';

class AdvisoryDetailScreen extends StatelessWidget {
  const AdvisoryDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Raymond Advisory")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          cardWrapper(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                StatWidget(title: "Entry", value: "420–435", color: Colors.black),
                StatWidget(title: "Target", value: "456", color: Colors.green),
                StatWidget(title: "SL", value: "410", color: Colors.red),
              ],
            ),
          ),
          const SizedBox(height: 14),

          cardWrapper(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Trade Details",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                InfoRow(title: "Return", value: "4.5%"),
                InfoRow(title: "Risk", value: "Moderate"),
                InfoRow(title: "Horizon", value: "0–10 Days"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
