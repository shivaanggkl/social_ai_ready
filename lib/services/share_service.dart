import 'package:flutter_riverpod/flutter_riverpod.dart';

final shareServiceProvider = Provider((ref) => ShareService());

/// Mock Share wrapper. Replace with share_plus when ready.
class ShareService {
  Future<void> shareText(String content) async {
    print("Mock ShareService → \"$content\"");
    await Future.delayed(const Duration(milliseconds: 300));
    print("✅ Content 'shared' successfully (simulated)");
  }
}
