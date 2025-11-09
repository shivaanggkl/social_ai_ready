import 'package:flutter_riverpod/flutter_riverpod.dart';

final premiumProvider = StateNotifierProvider<PremiumNotifier, bool>((ref) => PremiumNotifier());

class PremiumNotifier extends StateNotifier<bool> {
  PremiumNotifier() : super(false);

  void togglePremium() {
    state = !state;
    print(state ? "User upgraded to Premium 💎" : "User downgraded to Free");
  }

  bool get isPremium => state;
}
