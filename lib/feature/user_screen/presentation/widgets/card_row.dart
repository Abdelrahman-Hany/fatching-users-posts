import 'package:flutter/material.dart';

class CardRow extends StatelessWidget {
  const CardRow({super.key, required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, size: 20,),
          const SizedBox(width: 10),
          Text(text),
        ],
      ),
    );
  }
}