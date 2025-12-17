import 'package:flutter/material.dart';

import '../../consts/app_dimensions.dart';

class ElevatedGeneralBtn extends StatelessWidget {
  final Widget child;
  final VoidCallback onPressed;
  final Color bgColor;
  final double cornerRadius;

  const ElevatedGeneralBtn(
      {super.key, required this.child, required this.onPressed, this.bgColor = Colors
          .white, this.cornerRadius = AppDimensions.cornerRadiusSmall});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: () {
          onPressed();
        },
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(bgColor),
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(cornerRadius),
            ),
          ),
        ),
        child: child
    );
  }
}

