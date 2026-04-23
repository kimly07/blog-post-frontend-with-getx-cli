import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'custom_text.dart';

class CustomElevatedBtn extends StatelessWidget {
  final String? text;
  final Color? textColor;
  final Color? btnBackgroundColor;
  final Color? cicularProgressColor;
  final List<BoxShadow>? shadows;
  final VoidCallback? onPressed;
  final double width;
  final double height;
  final RxBool isLoading;
  final double textSize;
  final Widget? icon;

  const CustomElevatedBtn({
    super.key,
    this.btnBackgroundColor,
    this.onPressed,
    this.text,
    required this.width,
    this.textColor,
    required this.isLoading,
    this.textSize = 18.0,
    this.icon,
    this.cicularProgressColor,
    this.shadows,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(boxShadow: shadows),
      child: Obx(() => ElevatedButton(
        style: ElevatedButton.styleFrom(
          // padding: const EdgeInsets.symmetric(vertical: 13),
          backgroundColor: btnBackgroundColor ?? Colors.black,
          disabledBackgroundColor: (btnBackgroundColor ?? Colors.black).withOpacity(0.6),
          shadowColor: Colors.transparent,
          foregroundColor: Colors.white,
        ),
        onPressed: isLoading.value ? null : onPressed,
        child: isLoading.value
            ? SizedBox(
          height: 22,
          width: 22,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            color: cicularProgressColor ?? Colors.white,
          ),
        )
            : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              icon!,
              const SizedBox(width: 10),
            ],
            Text(
              text ?? '',
              style: TextStyle(
                color: textColor ?? Colors.white,
                fontSize: textSize,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      )),
    );
  }
}
