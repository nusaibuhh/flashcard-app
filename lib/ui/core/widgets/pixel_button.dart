import 'package:flutter/material.dart';
import 'package:pixel_study/ui/core/theme/pixel_theme.dart';

enum PixelButtonVariant {
  primary,
  secondary,
  softLavender,
}

/// Tactile pixel-styled button with subtle 3D bevel and press-down feedback.
class PixelButton extends StatefulWidget {
  const PixelButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = PixelButtonVariant.primary,
    this.height = 52,
    this.horizontalPadding = 20,
    this.fontSize = 16,
    this.borderRadius = 14,
    this.fullWidth = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final PixelButtonVariant variant;
  final double height;
  final double horizontalPadding;
  final double fontSize;
  final double borderRadius;
  final bool fullWidth;

  @override
  State<PixelButton> createState() => _PixelButtonState();
}

class _PixelButtonState extends State<PixelButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isPrimary = widget.variant == PixelButtonVariant.primary;
    final isSoftLavender = widget.variant == PixelButtonVariant.softLavender;

    final Color bgColor = isPrimary
        ? PixelColors.coralPrimary
        : (isSoftLavender ? PixelColors.surfaceLavender : PixelColors.surface);
    final Color borderColor = isPrimary
        ? PixelColors.coralBorder
        : PixelColors.lavenderBorder;
    final Color bottomLipColor = isPrimary
        ? PixelColors.coralShadow
        : (isSoftLavender ? const Color(0xFFD5C8F3) : const Color(0xFFE1D6F5));
    final Color textColor = isPrimary ? Colors.white : PixelColors.textPrimary;

    final buttonBody = AnimatedContainer(
      duration: const Duration(milliseconds: 80),
      transform: Matrix4.translationValues(0, _pressed ? 2 : 0, 0),
      height: widget.height,
      padding: EdgeInsets.symmetric(horizontal: widget.horizontalPadding),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(color: borderColor, width: 1.8),
        boxShadow: _pressed
            ? []
            : [
                BoxShadow(
                  color: bottomLipColor,
                  offset: const Offset(0, 3),
                  blurRadius: 0,
                ),
                const BoxShadow(
                  color: PixelColors.cardShadow,
                  offset: Offset(0, 5),
                  blurRadius: 10,
                ),
              ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (isPrimary)
            Positioned(
              top: 2,
              left: 6,
              right: 6,
              child: Container(
                height: 3,
                decoration: BoxDecoration(
                  color: PixelColors.coralHighlight.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          Text(
            widget.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: textColor,
              fontSize: widget.fontSize,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.1,
            ),
          ),
        ],
      ),
    );

    return GestureDetector(
      onTapDown: widget.onPressed == null
          ? null
          : (_) => setState(() => _pressed = true),
      onTapUp: widget.onPressed == null
          ? null
          : (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onPressed,
      child: MouseRegion(
        cursor: widget.onPressed != null
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        child: widget.fullWidth
            ? SizedBox(width: double.infinity, child: buttonBody)
            : buttonBody,
      ),
    );
  }
}
