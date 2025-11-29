import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/theme.dart';
import '../../utils/responsive.dart';

enum ButtonVariant { primary, secondary, ghost, outline }

enum ButtonSize { sm, md, lg, icon }

class RetroButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final ButtonVariant variant;
  final ButtonSize size;
  final Widget child;

  const RetroButton({
    Key? key,
    required this.onPressed,
    this.variant = ButtonVariant.primary,
    this.size = ButtonSize.md,
    required this.child,
  }) : super(key: key);

  @override
  State<RetroButton> createState() => _RetroButtonState();
}

class _RetroButtonState extends State<RetroButton> {
  bool _isPressed = false;

  Color _getBackgroundColor() {
    switch (widget.variant) {
      case ButtonVariant.primary:
        return RetroColors.orange;
      case ButtonVariant.secondary:
        return RetroColors.mint;
      case ButtonVariant.ghost:
        return Colors.transparent;
      case ButtonVariant.outline:
        return Colors.transparent;
    }
  }

  Color _getTextColor() {
    switch (widget.variant) {
      case ButtonVariant.primary:
        return Colors.white;
      case ButtonVariant.secondary:
        return RetroColors.text;
      case ButtonVariant.ghost:
        return RetroColors.text;
      case ButtonVariant.outline:
        return RetroColors.text;
    }
  }

  Border _getBorder() {
    switch (widget.variant) {
      case ButtonVariant.primary:
      case ButtonVariant.secondary:
        return Border.all(color: Colors.black, width: 4);
      case ButtonVariant.ghost:
        return Border.all(color: Colors.transparent, width: 4);
      case ButtonVariant.outline:
        return Border.all(color: RetroColors.text, width: 4);
    }
  }

  List<BoxShadow> _getShadow() {
    if (widget.variant == ButtonVariant.primary ||
        widget.variant == ButtonVariant.secondary) {
      return _isPressed
          ? []
          : [
              BoxShadow(
                color: Colors.black,
                offset: Offset(4, 4),
                blurRadius: 0,
                spreadRadius: 0,
              ),
            ];
    }
    return [];
  }

  double _getHeight(BuildContext context) {
    switch (widget.size) {
      case ButtonSize.sm:
        return context.responsiveValue(
          mobile: context.clampedVw(8, 48),
          tablet: 36.0,
        );
      case ButtonSize.md:
        return context.responsiveValue(
          mobile: context.clampedVw(10, 56),
          tablet: 48.0,
        );
      case ButtonSize.lg:
        return context.responsiveValue(
          mobile: context.clampedVw(12, 64),
          tablet: 56.0,
        );
      case ButtonSize.icon:
        return context.responsiveValue(
          mobile: context.clampedVw(10, 56),
          tablet: 48.0,
        );
    }
  }

  EdgeInsets _getPadding(BuildContext context) {
    if (widget.size == ButtonSize.icon) {
      return EdgeInsets.zero;
    }

    switch (widget.size) {
      case ButtonSize.sm:
        return context.responsiveValue(
          mobile: EdgeInsets.symmetric(horizontal: context.vw(3)),
          tablet: EdgeInsets.symmetric(horizontal: 16),
        );
      case ButtonSize.md:
        return context.responsiveValue(
          mobile: EdgeInsets.symmetric(horizontal: context.vw(4)),
          tablet: EdgeInsets.symmetric(horizontal: 24),
        );
      case ButtonSize.lg:
        return context.responsiveValue(
          mobile: EdgeInsets.symmetric(horizontal: context.vw(5)),
          tablet: EdgeInsets.symmetric(horizontal: 32),
        );
      default:
        return EdgeInsets.zero;
    }
  }

  double _getFontSize(BuildContext context) {
    switch (widget.size) {
      case ButtonSize.sm:
        return context.responsiveFontSize(2.5, 12, 16);
      case ButtonSize.md:
        return context.responsiveFontSize(3, 14, 18);
      case ButtonSize.lg:
        return context.responsiveFontSize(3.5, 16, 20);
      case ButtonSize.icon:
        return context.responsiveFontSize(3, 14, 18);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedScale(
        scale: _isPressed ? 0.98 : 1.0,
        duration: Duration(milliseconds: 100),
        child: Container(
          height: _getHeight(context),
          width: widget.size == ButtonSize.icon ? _getHeight(context) : null,
          decoration: BoxDecoration(
            color: _getBackgroundColor(),
            border: _getBorder(),
            boxShadow: _getShadow(),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.onPressed,
              child: Container(
                padding: _getPadding(context),
                child: Center(
                  child: DefaultTextStyle(
                    style: GoogleFonts.pressStart2p(
                      fontSize: _getFontSize(context),
                      color: _getTextColor(),
                      height: 1.2,
                    ),
                    child: widget.child,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
