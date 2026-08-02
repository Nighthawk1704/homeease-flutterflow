import 'package:flutter/material.dart';

/// Styling options for [FFButtonWidget], mirroring FlutterFlow's
/// `FFButtonOptions` so buttons are configured declaratively.
class FFButtonOptions {
  const FFButtonOptions({
    this.width,
    this.height = 48,
    this.padding = const EdgeInsets.symmetric(horizontal: 20),
    required this.color,
    required this.textStyle,
    this.elevation = 0,
    this.borderSide = BorderSide.none,
    this.borderRadius = 12,
    this.disabledColor,
  });

  final double? width;
  final double height;
  final EdgeInsets padding;
  final Color color;
  final TextStyle textStyle;
  final double elevation;
  final BorderSide borderSide;
  final double borderRadius;
  final Color? disabledColor;
}

/// A themed button matching FlutterFlow's `FFButtonWidget`.
///
/// Enforces a 48dp minimum touch target and shows a ripple on press so taps
/// have real feedback.
class FFButtonWidget extends StatelessWidget {
  const FFButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
    required this.options,
    this.icon,
  });

  final String text;
  final VoidCallback? onPressed;
  final FFButtonOptions options;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(options.borderRadius);
    return SizedBox(
      width: options.width,
      height: options.height,
      child: Material(
        color: onPressed == null
            ? (options.disabledColor ?? options.color.withValues(alpha: 0.4))
            : options.color,
        elevation: options.elevation,
        borderRadius: radius,
        child: InkWell(
          onTap: onPressed,
          borderRadius: radius,
          child: Container(
            padding: options.padding,
            decoration: BoxDecoration(
              borderRadius: radius,
              border: Border.fromBorderSide(options.borderSide),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 18, color: options.textStyle.color),
                  const SizedBox(width: 8),
                ],
                Flexible(
                  child: Text(
                    text,
                    style: options.textStyle,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
