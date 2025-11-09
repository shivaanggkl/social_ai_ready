import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/premium_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isPremium = ref.watch(premiumProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Profile & Settings")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text("You"),
            subtitle: Text("social.ai.user"),
          ),
          SwitchListTile(
            title: const Text("Auto-delete uploads"),
            value: true,
            onChanged: (_) {},
          ),
          ListTile(
            title: Text(isPremium ? "Premium: Active 💎" : "Premium: Free"),
            trailing: ElevatedButton(
              onPressed: () => ref.read(premiumProvider.notifier).togglePremium(),
              child: Text(isPremium ? "Downgrade" : "Upgrade"),
            ),
          ),
          const ListTile(
            title: Text("Language Mix"),
            subtitle: Text("English + Gujarati (placeholder)"),
          ),
        ],
      ),
    );
  }
}
