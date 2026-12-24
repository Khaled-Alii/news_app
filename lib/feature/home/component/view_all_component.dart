import 'package:flutter/material.dart';

class ViewAllComponent extends StatelessWidget {
  const ViewAllComponent({
    super.key,
    required this.title,
    this.labelText = 'View all',
    required this.onPressed,
  }) : color = Colors.white;

  const ViewAllComponent.blackText({
    super.key,
    required this.title,
    this.labelText = 'View all',
    required this.onPressed,
  }) : color = Colors.black;

  final String title;
  final String labelText;
  final VoidCallback? onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: onPressed,
            style: TextButton.styleFrom(
              foregroundColor: color,
            ),
            child: Text(
              labelText,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                decoration: TextDecoration.underline,
                decorationColor: color,
                color: color
              ),
            ),
          ),
        ],
      ),
    );
  }
}