import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme/theme.dart';
import 'providers/mood_provider.dart';
import 'widgets/layout.dart';
import 'screens/onboarding_screen.dart';
import 'screens/mood_input_screen.dart';
import 'screens/history_screen.dart';
import 'screens/insights_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => MoodProvider(),
      child: const MoodMapApp(),
    ),
  );
}

class MoodMapApp extends StatelessWidget {
  const MoodMapApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MoodMap',
      theme: RetroTheme.theme,
      debugShowCheckedModeBanner: false,
      home: Consumer<MoodProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return Scaffold(
              backgroundColor: RetroColors.cream,
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: RetroColors.peach,
                        border: Border.all(color: Colors.black, width: 4),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black,
                            offset: Offset(4, 4),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.sentiment_satisfied_alt,
                        size: 64,
                        color: RetroColors.text,
                      ),
                    ),
                    SizedBox(height: 24),
                    Text(
                      'MoodMap',
                      style: GoogleFonts.pressStart2p(
                        fontSize: 24,
                        color: RetroColors.text,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'LOADING...',
                      style: GoogleFonts.pressStart2p(
                        fontSize: 12,
                        color: RetroColors.gray,
                      ),
                    ),
                    SizedBox(height: 32),
                    CircularProgressIndicator(color: RetroColors.orange),
                  ],
                ),
              ),
            );
          }

          if (!provider.hasOnboarded) {
            return OnboardingScreen(
              onComplete: () {
                provider.completeOnboarding();
              },
            );
          }

          return const MoodMapHome();
        },
      ),
    );
  }
}

class MoodMapHome extends StatefulWidget {
  const MoodMapHome({Key? key}) : super(key: key);

  @override
  State<MoodMapHome> createState() => _MoodMapHomeState();
}

class _MoodMapHomeState extends State<MoodMapHome> {
  AppTab _currentTab = AppTab.input;

  void _handleTabChange(AppTab tab) {
    setState(() {
      _currentTab = tab;
    });
  }

  Widget _getCurrentScreen() {
    switch (_currentTab) {
      case AppTab.input:
        return MoodInputScreen(key: ValueKey('input'));
      case AppTab.history:
        return HistoryScreen(key: ValueKey('history'));
      case AppTab.insights:
        return InsightsScreen(key: ValueKey('insights'));
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      activeTab: _currentTab,
      onTabChange: _handleTabChange,
      showNav: true,
      child: _getCurrentScreen(),
    );
  }
}
