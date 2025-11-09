import 'package:flutter/material.dart';
import '../../core/widgets/primary_button.dart';

class PremiumScreen extends StatelessWidget {
  const PremiumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Unlock Premium")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Icon(Icons.diamond_outlined, size: 80),
            const SizedBox(height: 20),
            const ListTile(leading: Icon(Icons.flash_on), title: Text("Unlimited AI suggestions")),
            const ListTile(leading: Icon(Icons.theater_comedy), title: Text("Personal tone training")),
            const ListTile(leading: Icon(Icons.camera_alt_outlined), title: Text("Selfie feedback & filters")),
            const Spacer(),
            PrimaryButton(label: "Start 3-Day Free Trial", onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
