import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/theme.dart';
import '../utils/responsive.dart';
import '../widgets/ui/button.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onComplete;

  const OnboardingScreen({Key? key, required this.onComplete})
    : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  late AnimationController _floatController1;
  late AnimationController _floatController2;
  late Animation<double> _floatAnimation1;
  late Animation<double> _floatAnimation2;

  @override
  void initState() {
    super.initState();

    _floatController1 = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _floatController2 = AnimationController(
      duration: Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);

    _floatAnimation1 = Tween<double>(begin: 0, end: -10).animate(
      CurvedAnimation(parent: _floatController1, curve: Curves.easeInOut),
    );

    _floatAnimation2 = Tween<double>(begin: 0, end: 10).animate(
      CurvedAnimation(parent: _floatController2, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    try {
      _floatController1.stop();
      _floatController1.dispose();
    } catch (e) {
      debugPrint('Error disposing floatController1: $e');
    }

    try {
      _floatController2.stop();
      _floatController2.dispose();
    } catch (e) {
      debugPrint('Error disposing floatController2: $e');
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 500),
      builder: (context, value, child) {
        return Opacity(opacity: value, child: child);
      },
      child: Container(
        color: RetroColors.cream,
        padding: context.responsiveValue(
          mobile: EdgeInsets.all(context.vw(6)),
          tablet: EdgeInsets.all(32),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Main icon with decorations
                  Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      // Center icon
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0.8, end: 1.0),
                        duration: Duration(milliseconds: 600),
                        curve: Curves.elasticOut,
                        builder: (context, scale, child) {
                          return Transform.scale(scale: scale, child: child);
                        },
                        child: Container(
                          width: context.responsiveValue(
                            mobile: context.clampedVw(60, 320),
                            tablet: 256.0,
                          ),
                          height: context.responsiveValue(
                            mobile: context.clampedVw(60, 320),
                            tablet: 256.0,
                          ),
                          decoration: BoxDecoration(
                            color: RetroColors.peach,
                            border: Border.all(color: Colors.black, width: 4),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black,
                                offset: Offset(8, 8),
                                blurRadius: 0,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.sentiment_satisfied_alt,
                            size: context.responsiveValue(
                              mobile: context.clampedVw(30, 150),
                              tablet: 120.0,
                            ),
                            color: RetroColors.text,
                          ),
                        ),
                      ),

                      // Floating decoration 1
                      AnimatedBuilder(
                        animation: _floatAnimation1,
                        builder: (context, child) {
                          return Positioned(
                            top: _floatAnimation1.value,
                            right: context.responsiveValue(
                              mobile: -context.vw(2),
                              tablet: -16.0,
                            ),
                            child: child!,
                          );
                        },
                        child: Container(
                          width: context.responsiveValue(
                            mobile: context.clampedVw(12, 60),
                            tablet: 48.0,
                          ),
                          height: context.responsiveValue(
                            mobile: context.clampedVw(12, 60),
                            tablet: 48.0,
                          ),
                          decoration: BoxDecoration(
                            color: RetroColors.mint,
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
                            Icons.wb_sunny,
                            size: context.responsiveValue(
                              mobile: context.clampedVw(6, 30),
                              tablet: 24.0,
                            ),
                            color: RetroColors.text,
                          ),
                        ),
                      ),

                      // Floating decoration 2
                      AnimatedBuilder(
                        animation: _floatAnimation2,
                        builder: (context, child) {
                          return Positioned(
                            bottom: _floatAnimation2.value,
                            left: context.responsiveValue(
                              mobile: -context.vw(2),
                              tablet: -16.0,
                            ),
                            child: child!,
                          );
                        },
                        child: Container(
                          width: context.responsiveValue(
                            mobile: context.clampedVw(12, 60),
                            tablet: 48.0,
                          ),
                          height: context.responsiveValue(
                            mobile: context.clampedVw(12, 60),
                            tablet: 48.0,
                          ),
                          decoration: BoxDecoration(
                            color: RetroColors.lavender,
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
                            Icons.favorite,
                            size: context.responsiveValue(
                              mobile: context.clampedVw(6, 30),
                              tablet: 24.0,
                            ),
                            color: RetroColors.text,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(
                    height: context.responsiveValue(
                      mobile: context.vw(8),
                      tablet: 40.0,
                    ),
                  ),

                  // Title and description
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: Duration(milliseconds: 600),
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(0, 20 * (1 - value)),
                          child: child,
                        ),
                      );
                    },
                    child: Column(
                      children: [
                        Text(
                          'MoodMap',
                          style: GoogleFonts.pressStart2p(
                            fontSize: context.responsiveFontSize(6, 24, 32),
                            color: RetroColors.text,
                            height: 1.2,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(
                          height: context.responsiveValue(
                            mobile: context.vw(4),
                            tablet: 20.0,
                          ),
                        ),
                        Text(
                          'Track your daily emotions and discover patterns',
                          style: GoogleFonts.vt323(
                            fontSize: context.responsiveFontSize(4.5, 24, 28),
                            color: RetroColors.gray,
                            height: 1.4,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Start button
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: Duration(milliseconds: 800),
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0, 50 * (1 - value)),
                    child: child,
                  ),
                );
              },
              child: RetroButton(
                onPressed: widget.onComplete,
                size: ButtonSize.lg,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('START'),
                    SizedBox(
                      width: context.responsiveValue(
                        mobile: context.vw(2),
                        tablet: 8.0,
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward,
                      size: context.responsiveValue(
                        mobile: context.clampedVw(4, 20),
                        tablet: 16.0,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
