import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_ai/models/message.dart';

class ChatNotifier extends StateNotifier<AsyncValue<List<Message>>> {
  ChatNotifier() : super(const AsyncValue.data([]));

  void addMessage(Message message) {
    final current = state.value ?? [];
    state = AsyncValue.data([...current, message]);
  }

  Future<void> sendMessage(String text) async {
    final current = state.value ?? [];
    final newMsg = Message(
      text: text,
      sender: 'user',
      timestamp: DateTime.now(),
    );
    state = AsyncValue.data([...current, newMsg]);
  }

  /// ✅ Added this method (fixes missing generateReplies)
  Future<void> generateReplies(String input, String mood) async {
    final current = state.value ?? [];
    state = const AsyncValue.loading();

    try {
      // Fake AI / suggestion logic for now
      await Future.delayed(const Duration(seconds: 1));

      final reply = Message(
        text: "Here's a ${mood.isNotEmpty ? mood + ' ' : ''}reply to: $input",
        sender: 'ai',
        timestamp: DateTime.now(),
      );

      state = AsyncValue.data([...current, reply]);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

final chatProvider =
    StateNotifierProvider<ChatNotifier, AsyncValue<List<Message>>>(
  (ref) => ChatNotifier(),
);
