import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/advisory_provider.dart';
import '../widgets/card_wrapper.dart';
import '../widgets/info_row.dart';
import 'advisory_detail_screen.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String selectedMethod = "razorpay";

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AdvisoryProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Complete Payment")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _advisorySummary(),
          const SizedBox(height: 14),

          _paymentMethods(),
          const SizedBox(height: 20),

          _payButton(provider),
          const SizedBox(height: 10),

          _secureNote(),
        ],
      ),
    );
  }

  Widget _advisorySummary() {
    return cardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Raymond – Intraday Buy",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          SizedBox(height: 10),

          InfoRow(title: "Target", value: "₹456"),
          InfoRow(title: "Stoploss", value: "₹410"),
          Divider(),
          Center(
            child: Text(
              "₹299",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _paymentMethods() {
    return cardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Choose Payment Method",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          _methodTile(
            id: "razorpay",
            title: "Razorpay",
            subtitle: "UPI • Cards • Netbanking",
            icon: Icons.account_balance_wallet,
          ),
          _methodTile(
            id: "paytm",
            title: "Paytm",
            subtitle: "Wallet • UPI",
            icon: Icons.payment,
          ),
          _methodTile(
            id: "upi",
            title: "UPI",
            subtitle: "Google Pay • PhonePe • BHIM",
            icon: Icons.qr_code,
          ),
        ],
      ),
    );
  }

  Widget _methodTile({
    required String id,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final isSelected = selectedMethod == id;

    return InkWell(
      onTap: () => setState(() => selectedMethod = id),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey.shade300,
          ),
          color: isSelected ? Colors.blue.withOpacity(0.05) : Colors.white,
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? Colors.blue : Colors.grey),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: Colors.blue),
          ],
        ),
      ),
    );
  }

  Widget _payButton(AdvisoryProvider provider) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // 🔴 Later connect Razorpay / Paytm here
          provider.unlockAdvisory();

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => const AdvisoryDetailScreen(),
            ),
          );
        },
        child: const Padding(
          padding: EdgeInsets.symmetric(vertical: 16),
          child: Text(
            "Pay ₹299 & Unlock Advisory",
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }

  Widget _secureNote() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.lock, size: 16, color: Colors.green),
        SizedBox(width: 6),
        Text(
          "100% Secure Payment",
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}
