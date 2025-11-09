import 'package:flutter_riverpod/flutter_riverpod.dart';

final moodProvider = StateNotifierProvider<MoodNotifier, String>((ref) => MoodNotifier());

class MoodNotifier extends StateNotifier<String> {
  MoodNotifier() : super("Flirty 😏");

  void setMood(String newMood) {
    state = newMood;
    // TODO: persist to user prefs if needed later.
    print("Mood updated → $newMood");
  }
}
