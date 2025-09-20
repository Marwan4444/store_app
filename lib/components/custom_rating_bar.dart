import 'package:flutter/material.dart';

class CustomRatingBar extends StatelessWidget {
  final int stars;     // عدد النجوم (1 - 5)
  final double percent; // نسبة التقييم (0.0 → 1.0)

  const CustomRatingBar({
    Key? key,
    required this.stars,
    required this.percent,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          // النص بتاع عدد النجوم
          SizedBox(
            width: 40,
            child: Text(
              "$stars ★",
              style: TextStyle(
                fontSize: 14,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          // Progress Bar
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: percent,
                backgroundColor: Colors.grey.shade300,
                color: Colors.amber,
                minHeight: 10,
              ),
            ),
          ),

          SizedBox(width: 10),

          // النسبة %
          Text(
            "${(percent * 100).toInt()}%",
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}
