import 'package:flutter/material.dart';

class elevatedButton extends StatelessWidget {
  final double? radius;
  final String? childText;
  final double? fontsize;
  final double? height;
  final double? width;
  final FontWeight? fontWeight;
  final Color? backgroundColor;
  final Color? textColor;
  final VoidCallback? onPressed;
  elevatedButton({
    super.key,
    required this.radius,
    required this.fontsize,
    required this.height,
    required this.width,
    required this.fontWeight,
    required this.backgroundColor,
    required this.textColor,
    required this.childText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        alignment: Alignment.center,
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.all(Radius.circular(radius!)),
        ),
        child: Text(
          childText!,
          style: TextStyle(
            fontWeight: fontWeight,
            fontSize: fontsize,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
