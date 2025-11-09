import 'package:flutter/material.dart';
import '../../core/widgets/primary_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        children: const [
          _OnboardCard(title: "Upload chat or selfie", icon: Icons.chat_bubble_outline),
          _OnboardCard(title: "Pick your vibe", icon: Icons.emoji_emotions_outlined),
          _OnboardCard(title: "Get perfect replies & memes", icon: Icons.star_outline),
        ],
      ),
      bottomSheet: SizedBox(
        height: 100,
        child: Center(
          child: PrimaryButton(
            label: "Continue",
            onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
          ),
        ),
      ),
    );
  }
}

class _OnboardCard extends StatelessWidget {
  final String title;
  final IconData icon;
  const _OnboardCard({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 80, color: Colors.deepPurple),
          const SizedBox(height: 20),
          Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
