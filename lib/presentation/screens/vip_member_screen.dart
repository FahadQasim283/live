import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/text_styles.dart';
import '../../core/models/vip_package.dart';
import '../../core/shared/widgets/widgets.dart';

class VipMemberScreen extends StatefulWidget {
  const VipMemberScreen({super.key});

  @override
  State<VipMemberScreen> createState() => _VipMemberScreenState();
}

class _VipMemberScreenState extends State<VipMemberScreen> {
  final List<VipPackage> _packages = VipPackage.getAllPackages();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'VIP Membership',
          style: AppTextStyles.titleLarge.copyWith(color: AppColors.textPrimary),
        ),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _packages.length,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final package = _packages[index];
          return _buildVipCard(package);
        },
      ),
    );
  }

  Widget _buildVipCard(VipPackage package) {
    // Define gradient based on VIP type
    List<Color> gradient;
    switch (package.type) {
      case VipType.vvip:
        gradient = [AppColors.magenta, AppColors.pink];
        break;
      case VipType.king:
        gradient = [const Color(0xFFFFD700), const Color(0xFFFFA500)]; // Gold
        break;
      case VipType.host:
        gradient = [AppColors.electricBlue, AppColors.cyan];
        break;
      case VipType.vip:
        gradient = [AppColors.cyan, AppColors.electricBlue];
        break;
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.surface, AppColors.surfaceLight],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: gradient.first.withOpacity(0.5), width: 2),
        boxShadow: [
          BoxShadow(
            color: gradient.first.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with image and name
            Row(
              children: [
                // VIP Image/Icon
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: gradient),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: gradient.first.withOpacity(0.4),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(_getVipIcon(package.type), size: 40, color: Colors.white),
                ),
                const SizedBox(width: 16),
                // Name and description
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: gradient),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          package.name,
                          style: AppTextStyles.titleLarge.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        package.description,
                        style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Amount
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.monetization_on, color: gradient.first, size: 28),
                  const SizedBox(width: 8),
                  Text(
                    _formatAmount(package.amount),
                    style: AppTextStyles.headlineMedium.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Features
            Text(
              'Features:',
              style: AppTextStyles.titleSmall.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            ...package.features.map(
              (feature) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: gradient),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        feature,
                        style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Add Now Button
            SizedBox(
              width: double.infinity,
              child: AppButton(
                text: 'Add Now',
                onPressed: () => _handleAddPackage(package),
                type: AppButtonType.gradient,
                gradientColors: gradient,
                icon: const Icon(Icons.add_shopping_cart, color: Colors.white, size: 20),
                isFullWidth: true,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getVipIcon(VipType type) {
    switch (type) {
      case VipType.vvip:
        return Icons.workspace_premium;
      case VipType.king:
        return Icons.emoji_events;
      case VipType.host:
        return Icons.star;
      case VipType.vip:
        return Icons.diamond;
    }
  }

  String _formatAmount(int amount) {
    if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(0)}K';
    }
    return amount.toString();
  }

  void _handleAddPackage(VipPackage package) {
    AppAlertDialog.show(
      context,
      title: 'Purchase ${package.name}',
      message:
          'Are you sure you want to purchase ${package.name} membership for ${_formatAmount(package.amount)}?',
      type: AppAlertType.info,
      confirmText: 'Purchase',
      cancelText: 'Cancel',
      onConfirm: () {
        Navigator.of(context).pop();
        AppSnackBar.show(
          context,
          message: '${package.name} membership purchased successfully!',
          type: AppAlertType.success,
        );
        // Add purchase logic here
      },
    );
  }
}
