import 'package:flutter/material.dart';
import 'package:todo_clean_architecture/features/todo/presentation/widgets/app_text.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    this.border,
    this.color,
    required this.text,
    this.textColor,
    this.onTap,
    this.paddingVertical = 0.0,
    this.paddingHorizontal = 0.0,
    this.radius = 0.0,
  });

  final BoxBorder? border;
  final Color? color;
  final String text;
  final Color? textColor;
  final double paddingVertical;
  final double paddingHorizontal;
  final double radius;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: paddingVertical,
          horizontal: paddingVertical,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          border: border,
          color: color,
        ),
        child: AppText(
          text: text,
          color: textColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
