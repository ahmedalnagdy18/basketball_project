import 'package:flutter/material.dart';

class ButtonWidget extends StatelessWidget {
  const ButtonWidget({super.key, required this.onPressed, required this.title});
  final void Function() onPressed;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: MaterialButton(
        height: 56,
        minWidth: double.infinity,
        elevation: 0,
        shape: ContinuousRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(50),
        ),
        onPressed: onPressed,
        color: Colors.orange,
        child: Text(title),
      ),
    );
  }
}
