import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../themes/app_colors.dart';

class ButtonWidget extends StatelessWidget {
  final bool isLoading;
  final bool isDisable;
  final Widget child;
  final Function() onPressed;
  final Color? color;
  const ButtonWidget({
    super.key,
    required this.child,
    required this.onPressed,
    this.isLoading = false,
    this.isDisable = false,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 18, horizontal: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          backgroundColor: color ?? AppColors.primaryDark,
        ),
        onPressed: isDisable
            ? null
            : isLoading
            ? null
            : onPressed,
        child: isDisable
            ? child
            : isLoading
            ? LoadingAnimationWidget.threeArchedCircle(color: AppColors.primary, size: 20)
            : child,
      ),
    );
  }
}
