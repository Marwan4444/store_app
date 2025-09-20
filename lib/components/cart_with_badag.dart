import 'package:flutter/material.dart';

class CartIconWithBadge extends StatelessWidget {
  final int count;
  final VoidCallback onPressed;

  const CartIconWithBadge({
    Key? key,
    required this.count,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); 
    final colors = theme.colorScheme;
    return Stack(
      clipBehavior: Clip.none, // عشان البادج يخرج برة الأيقونة
      children: [
        IconButton(
          icon: Icon(Icons.shopping_cart, color:colors.onBackground),
          onPressed: onPressed,
        ),
        if (count > 0) // يظهر بس لو فيه عناصر
          Positioned(
            right: 4,
            top: 4,
            child: Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              constraints: BoxConstraints(
                minWidth: 20,
                minHeight: 20,
              ),
              child: Center(
                child: Text(
                  '$count',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
