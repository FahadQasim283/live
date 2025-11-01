import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/text_styles.dart';

class LiveScreen extends StatelessWidget {
  const LiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Live')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Live Stream', style: AppTextStyles.displaySmall),
            const SizedBox(height: 12),
            Text('This is the center live screen.', style: AppTextStyles.bodyLarge),
          ],
        ),
      ),
    );
  }
}
