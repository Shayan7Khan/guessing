import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// A reusable rectangular button that follows app styling
/// and supports responsive sizing and loading state.
class RectangularButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double? height;
  final double? width;
  final double radius;
  final Color? backgroundColor;
  final Color? textColor;
  final double? fontSize;
  final bool isLoading;
  final FontWeight? fontWeight;

  const RectangularButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.height,
    this.width,
    this.radius = 14,
    this.backgroundColor,
    this.textColor,
    this.fontSize,
    this.isLoading = false,
    this.fontWeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Color bg = backgroundColor ?? Theme.of(context).colorScheme.primary;
    final Color fg = textColor ?? Colors.white;

    final double btnHeight = height ?? 45.h;
    final double btnWidth = width ?? double.infinity;
    final double labelSize = fontSize ?? 16.sp;

    return SizedBox(
      width: btnWidth,
      height: btnHeight,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          minimumSize: Size(btnWidth, btnHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? SizedBox(
                height: 20.r,
                width: 20.r,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: fg,
                ),
              )
            : Text(
                text,
                style: TextStyle(
                  color: fg,
                  fontSize: labelSize,
                  fontWeight: fontWeight ?? FontWeight.w600,
                ),
              ),
      ),
    );
  }
}