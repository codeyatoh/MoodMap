import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/theme.dart';
import '../utils/responsive.dart';

enum AppTab { input, history, insights }

class AppLayout extends StatelessWidget {
  final Widget child;
  final AppTab activeTab;
  final Function(AppTab) onTabChange;
  final bool showNav;

  const AppLayout({
    Key? key,
    required this.child,
    required this.activeTab,
    required this.onTabChange,
    this.showNav = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RetroColors.cream,
      body: Center(
        child: Container(
          constraints: BoxConstraints(maxWidth: 448),
          decoration: BoxDecoration(
            color: RetroColors.cream,
            border: Border(
              left: BorderSide(color: Colors.black, width: 4),
              right: BorderSide(color: Colors.black, width: 4),
            ),
          ),
          child: Stack(
            children: [
              // Main content area
              Positioned.fill(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: context.responsiveValue(
                      mobile: EdgeInsets.fromLTRB(
                        context.vw(4),
                        context.vw(4),
                        context.vw(4),
                        context.responsiveValue(
                          mobile: context.vh(25),
                          tablet: 128.0,
                        ),
                      ),
                      tablet: EdgeInsets.fromLTRB(24, 24, 24, 128),
                    ),
                    child: AnimatedSwitcher(
                      duration: Duration(milliseconds: 300),
                      transitionBuilder: (child, animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: Offset(0, 0.1),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        );
                      },
                      child: child,
                    ),
                  ),
                ),
              ),

              // Bottom Navigation
              if (showNav)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: context.responsiveValue(
                      mobile: EdgeInsets.fromLTRB(
                        context.vw(4),
                        0,
                        context.vw(4),
                        context.vw(4),
                      ),
                      tablet: EdgeInsets.fromLTRB(24, 0, 24, 24),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: RetroColors.surface,
                        border: Border.all(color: Colors.black, width: 4),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black,
                            offset: Offset(6, 6),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                      padding: context.responsiveValue(
                        mobile: EdgeInsets.all(context.vw(2)),
                        tablet: EdgeInsets.all(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _NavButton(
                            icon: Icons.calendar_today,
                            label: 'History',
                            active: activeTab == AppTab.history,
                            onTap: () => onTabChange(AppTab.history),
                          ),

                          // Elevated center button
                          Transform.translate(
                            offset: context.responsiveValue(
                              mobile: Offset(0, -context.vw(12)),
                              tablet: Offset(0, -32),
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () => onTabChange(AppTab.input),
                                borderRadius: BorderRadius.zero,
                                child: Padding(
                                  // Increase tap area for easier clicking
                                  padding: EdgeInsets.all(
                                    context.responsiveValue(
                                      mobile: context.vw(2),
                                      tablet: 8.0,
                                    ),
                                  ),
                                  child: Container(
                                    width: context.responsiveValue(
                                      mobile: context.clampedVw(16, 80),
                                      tablet: 64.0,
                                    ),
                                    height: context.responsiveValue(
                                      mobile: context.clampedVw(16, 80),
                                      tablet: 64.0,
                                    ),
                                    decoration: BoxDecoration(
                                      color: activeTab == AppTab.input
                                          ? RetroColors.orange
                                          : RetroColors.text,
                                      border: Border.all(
                                        color: Colors.black,
                                        width: 4,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black,
                                          offset: Offset(6, 6),
                                          blurRadius: 0,
                                        ),
                                      ],
                                    ),
                                    child: Icon(
                                      Icons.add,
                                      color: Colors.white,
                                      size: context.responsiveValue(
                                        mobile: context.clampedVw(8, 40),
                                        tablet: 32.0,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          _NavButton(
                            icon: Icons.bar_chart,
                            label: 'Insights',
                            active: activeTab == AppTab.insights,
                            onTap: () => onTabChange(AppTab.insights),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavButton({
    Key? key,
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          color: Colors.transparent,
          padding: context.responsiveValue(
            mobile: EdgeInsets.symmetric(
              vertical: context.vw(1.5),
              horizontal: context.vw(2),
            ),
            tablet: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: active ? RetroColors.orange : RetroColors.gray,
                size: context.responsiveValue(
                  mobile: context.clampedVw(6, 32),
                  tablet: 24.0,
                ),
              ),
              SizedBox(
                height: context.responsiveValue(
                  mobile: context.vw(0.5),
                  tablet: 4.0,
                ),
              ),
              Text(
                label,
                style: GoogleFonts.pressStart2p(
                  fontSize: context.responsiveValue(
                    mobile: context.clampedVw(1.8, 10),
                    tablet: 8.0,
                  ),
                  color: active ? RetroColors.orange : RetroColors.gray,
                  height: 1.2,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
