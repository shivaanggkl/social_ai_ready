import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final aiServiceProvider = Provider((ref) => AIService());

class AIService {
  /// Mock suggestion generator.
  /// TODO: Replace with real backend call to your Node/Spring service or OpenAI API.
  Future<List<String>> generateSuggestions(String input, String mood) async {
    print("AIService.generateSuggestions → input='$input' | mood='$mood'");
    await Future.delayed(const Duration(seconds: 1)); // simulate latency

    final mock = <String, List<String>>{
      "Flirty 😏": [
        "You're dangerously charming 😅",
        "Are you this smooth with everyone?",
        "I might need a warning label for your smile 😉",
      ],
      "Confident 😎": [
        "Game on. Let's see what you’ve got 💪",
        "Confidence level: CEO of replies.",
        "That’s how pros text.",
      ],
      "Funny 😂": [
        "I’d laugh, but my coffee just came out my nose ☕😂",
        "That was so bad, it’s good!",
        "Classic. You should do stand-up.",
      ],
    };

    final responses = mock[mood] ?? ["Solid vibe. Keep it simple and playful."];
    responses.shuffle(Random());
    print("AIService mock return → ${responses.length} options");
    return responses;
  }
}
