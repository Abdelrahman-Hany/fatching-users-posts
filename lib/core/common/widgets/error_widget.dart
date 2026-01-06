import 'package:flutter/material.dart';
import 'package:sarmad/core/theme/app_palette.dart';

class FailureWidget extends StatelessWidget {
  final String message;
  const FailureWidget({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 50, color: AppPalette.errorColor),
            const SizedBox(height: 10),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppPalette.textSecondary, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}