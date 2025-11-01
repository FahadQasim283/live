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
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.8,
        ),
        itemCount: _packages.length,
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
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: gradient.first.withOpacity(0.4), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: gradient.first.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // VIP Icon
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: gradient),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: gradient.first.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(_getVipIcon(package.type), size: 28, color: Colors.white),
                ),
                // VIP Name
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: gradient),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    package.name,
                    style: AppTextStyles.labelLarge.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Amount in INR
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 5),
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: gradient.first.withOpacity(0.3)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '₹${_formatAmountINR(package.amount)}',
                    style: AppTextStyles.titleMedium.copyWith(
                      color: gradient.first,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    'INR',
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.textTertiary,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            // Add Now Button
            SizedBox(
              width: double.infinity,
              height: 36,
              child: ElevatedButton(
                onPressed: () => _handleAddPackage(package),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  elevation: 0,
                ),
                child: Ink(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: gradient),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Container(
                    alignment: Alignment.center,
                    child: Text(
                      'Add Now',
                      style: AppTextStyles.labelMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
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

  String _formatAmountINR(int amount) {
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
          'Are you sure you want to purchase ${package.name} membership for ₹${_formatAmountINR(package.amount)} INR?',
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
