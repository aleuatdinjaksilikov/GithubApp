import 'package:flutter/material.dart';

class CustomIconButton extends StatelessWidget {
  const CustomIconButton({super.key, required this.icon, required this.onPressed, this.btnStyle});

  final Widget icon;
  final VoidCallback onPressed;
  final ButtonStyle? btnStyle;


  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: onPressed, icon: icon,style: btnStyle,);
  }
}
