import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'features/splash/splash_screen.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/login/login_screen.dart';
import 'features/home/home_screen.dart';
import 'features/suggestions/suggestion_screen.dart';
import 'features/gallery/visual_gallery_screen.dart';
import 'features/preview/preview_screen.dart';
import 'features/profile/profile_screen.dart';
import 'features/premium/premium_screen.dart';
import 'package:social_ai/models/message.dart'; // ✅ added: allows Message(...) below

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: SocialAIApp()));
}

class SocialAIApp extends StatelessWidget {
  const SocialAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Social AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashScreen(),
        '/onboarding': (_) => const OnboardingScreen(),
        '/login': (_) => const LoginScreen(),
        '/home': (_) => const HomeScreen(),
        '/suggestions': (_) => SuggestionScreen(
              list: [
                Message(
                  text: 'Try meditation for focus today.',
                  sender: 'ai',
                  timestamp: DateTime.now(),
                ),
                Message(
                  text: 'Walk 10 minutes to clear your mind.',
                  sender: 'ai',
                  timestamp: DateTime.now(),
                ),
              ],
            ),
        '/gallery': (_) => const VisualGalleryScreen(),
        '/preview': (_) => const PreviewScreen(),
        '/profile': (_) => const ProfileScreen(),
        '/premium': (_) => const PremiumScreen(),
      },
    );
  }
}
