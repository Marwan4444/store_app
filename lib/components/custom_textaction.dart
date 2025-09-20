import 'package:flutter/material.dart';

class CustomTextAction extends StatelessWidget {
  final String questionText;
  final String actionText;
  final VoidCallback onTap;

  const CustomTextAction({
    super.key,
    required this.questionText,
    required this.actionText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          questionText,
          style: const TextStyle(color: Color.fromARGB(179, 69, 69, 69)),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            actionText,
            style:  TextStyle(
              color: Colors.grey.shade600,
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}
