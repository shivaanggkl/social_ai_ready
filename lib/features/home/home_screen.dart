import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/mood_chip.dart';
import '../../providers/mood_provider.dart';
import '../../providers/chat_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});
  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  bool isChatMode = true;
  final _controller = TextEditingController();
  final moods = const ["Flirty 😏", "Confident 😎", "Funny 😂"];

  @override
  Widget build(BuildContext context) {
    final currentMood = ref.watch(moodProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("VibeHub"),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ToggleButtons(
              isSelected: [isChatMode, !isChatMode],
              onPressed: (i) => setState(() => isChatMode = (i == 0)),
              borderRadius: BorderRadius.circular(20),
              children: const [
                Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text("💬 Chat")),
                Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text("📸 Image")),
              ],
            ),
            const SizedBox(height: 16),
            const Text("Choose your vibe:"),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: moods.map((m) => MoodChip(
                  label: m,
                  selected: currentMood == m,
                  onTap: () => ref.read(moodProvider.notifier).setMood(m),
                )).toList(),
              ),
            ),
            const SizedBox(height: 16),
            if (isChatMode) ...[
              TextField(
                controller: _controller,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: "Paste chat or type message...",
                ),
              ),
            ] else ...[
              Container(
                height: 140,
                width: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text("Image Mode (placeholder)"),
              )
            ],
            const Spacer(),
            PrimaryButton(
              label: "Let AI Help Me",
              onPressed: () async {
                final input = _controller.text.trim().isEmpty ? "hey" : _controller.text.trim();
                await ref.read(chatProvider.notifier).generateReplies(input, currentMood);
                if (!mounted) return;
                Navigator.pushNamed(context, '/suggestions');
              },
            ),
          ],
        ),
      ),
    );
  }
}
