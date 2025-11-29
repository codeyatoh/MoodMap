import 'package:flutter/material.dart';
import '../../theme/theme.dart';
import '../../utils/responsive.dart';

enum CardVariant { defaultVariant, flat }

class RetroCard extends StatelessWidget {
  final Widget child;
  final CardVariant variant;
  final VoidCallback? onTap;

  const RetroCard({
    Key? key,
    required this.child,
    this.variant = CardVariant.defaultVariant,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 300),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: child,
          ),
        );
      },
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: variant == CardVariant.defaultVariant
                ? RetroColors.surface
                : RetroColors.gray.withOpacity(0.05),
            border: Border.all(
              color: variant == CardVariant.defaultVariant
                  ? Colors.black
                  : RetroColors.gray.withOpacity(0.2),
              width: 4,
            ),
            boxShadow: variant == CardVariant.defaultVariant
                ? [
                    BoxShadow(
                      color: Colors.black,
                      offset: Offset(6, 6),
                      blurRadius: 0,
                      spreadRadius: 0,
                    ),
                  ]
                : [],
          ),
          padding: context.responsiveValue(
            mobile: EdgeInsets.all(context.vw(4)),
            tablet: EdgeInsets.all(24),
          ),
          child: child,
        ),
      ),
    );
  }
}
