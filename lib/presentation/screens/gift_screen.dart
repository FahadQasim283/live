import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/text_styles.dart';
import '../../core/models/virtual_gift.dart';
import '../../core/shared/widgets/widgets.dart';

class GiftScreen extends StatefulWidget {
  const GiftScreen({super.key});

  @override
  State<GiftScreen> createState() => _GiftScreenState();
}

class _GiftScreenState extends State<GiftScreen> {
  List<VirtualGift> _gifts = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadGifts();
  }

  void _loadGifts() {
    setState(() {
      _isLoading = true;
    });

    // Simulate loading - in real app, fetch from API
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _gifts = []; // Start with empty list
          _isLoading = false;
        });
      }
    });
  }

  void _addVirtualGift() {
    // Show dialog to add a virtual gift
    AppBottomSheet.show(
      context,
      title: 'Add Virtual Gift',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Select a gift to add to your collection',
            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          _buildGiftOption(
            name: 'Rose',
            value: 10,
            icon: Icons.local_florist,
            gradient: [AppColors.pink, AppColors.hotPink],
          ),
          const SizedBox(height: 12),
          _buildGiftOption(
            name: 'Diamond',
            value: 100,
            icon: Icons.diamond,
            gradient: [AppColors.cyan, AppColors.electricBlue],
          ),
          const SizedBox(height: 12),
          _buildGiftOption(
            name: 'Crown',
            value: 500,
            icon: Icons.workspace_premium,
            gradient: [AppColors.magenta, AppColors.pink],
          ),
          const SizedBox(height: 20),
          AppButton(
            text: 'Cancel',
            onPressed: () => Navigator.pop(context),
            type: AppButtonType.outline,
          ),
        ],
      ),
    );
  }

  Widget _buildGiftOption({
    required String name,
    required int value,
    required IconData icon,
    required List<Color> gradient,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          Navigator.pop(context);
          // Add gift to the list
          setState(() {
            final newGift = VirtualGift(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              name: name,
              imageUrl: '',
              value: value,
              receivedAt: DateTime.now(),
              senderName: 'Gift Shop',
              senderImage: 'https://i.pravatar.cc/150?img=50',
            );
            _gifts.insert(0, newGift);
          });
          AppSnackBar.show(
            context,
            message: '$name added to your collection!',
            type: AppAlertType.success,
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: gradient),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: AppTextStyles.titleMedium.copyWith(color: AppColors.textPrimary),
                    ),
                    Text(
                      '$value coins',
                      style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              Icon(Icons.add_circle_outline, color: gradient.first, size: 24),
            ],
          ),
        ),
      ),
    );
  }

  void _shareVirtualGift() {
    if (_gifts.isEmpty) {
      AppSnackBar.show(
        context,
        message: 'No gifts to share. Add some gifts first!',
        type: AppAlertType.warning,
      );
      return;
    }

    AppBottomSheet.show(
      context,
      title: 'Share Virtual Gift',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Select a gift to share with your friends',
            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 300,
            child: ListView.separated(
              itemCount: _gifts.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final gift = _gifts[index];
                return _buildShareGiftItem(gift);
              },
            ),
          ),
          const SizedBox(height: 20),
          AppButton(
            text: 'Cancel',
            onPressed: () => Navigator.pop(context),
            type: AppButtonType.outline,
          ),
        ],
      ),
    );
  }

  Widget _buildShareGiftItem(VirtualGift gift) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          Navigator.pop(context);
          _showShareOptions(gift);
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [AppColors.electricBlue, AppColors.cyan]),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    gift.name[0],
                    style: AppTextStyles.headlineSmall.copyWith(color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      gift.name,
                      style: AppTextStyles.titleMedium.copyWith(color: AppColors.textPrimary),
                    ),
                    Text(
                      '${gift.value} coins • From ${gift.senderName}',
                      style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              Icon(Icons.share, color: AppColors.electricBlue, size: 24),
            ],
          ),
        ),
      ),
    );
  }

  void _showShareOptions(VirtualGift gift) {
    AppBottomSheet.show(
      context,
      title: 'Share "${gift.name}"',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildShareOptionButton(
            icon: Icons.chat_bubble_outline,
            title: 'Share via Chat',
            gradient: [AppColors.electricBlue, AppColors.cyan],
            onTap: () {
              Navigator.pop(context);
              AppSnackBar.show(
                context,
                message: 'Sharing ${gift.name} via chat...',
                type: AppAlertType.info,
              );
            },
          ),
          const SizedBox(height: 12),
          _buildShareOptionButton(
            icon: Icons.people_outline,
            title: 'Share with Friends',
            gradient: [AppColors.pink, AppColors.magenta],
            onTap: () {
              Navigator.pop(context);
              AppSnackBar.show(
                context,
                message: 'Sharing ${gift.name} with friends...',
                type: AppAlertType.info,
              );
            },
          ),
          const SizedBox(height: 12),
          _buildShareOptionButton(
            icon: Icons.qr_code,
            title: 'Share via QR Code',
            gradient: [AppColors.magenta, AppColors.electricBlue],
            onTap: () {
              Navigator.pop(context);
              AppSnackBar.show(
                context,
                message: 'Generating QR code for ${gift.name}...',
                type: AppAlertType.info,
              );
            },
          ),
          const SizedBox(height: 20),
          AppButton(
            text: 'Cancel',
            onPressed: () => Navigator.pop(context),
            type: AppButtonType.outline,
          ),
        ],
      ),
    );
  }

  Widget _buildShareOptionButton({
    required IconData icon,
    required String title,
    required List<Color> gradient,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: gradient),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: gradient.first.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.white, size: 28),
              const SizedBox(width: 16),
              Expanded(
                child: Text(title, style: AppTextStyles.titleMedium.copyWith(color: Colors.white)),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
            ],
          ),
        ),
      ),
    );
  }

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
          'Virtual Gifts',
          style: AppTextStyles.titleLarge.copyWith(color: AppColors.textPrimary),
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Header with count
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColors.surface, AppColors.surfaceLight],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.electricBlue.withOpacity(0.3)),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.shadowColor,
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [AppColors.pink, AppColors.magenta]),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Icon(Icons.card_giftcard, color: Colors.white, size: 32),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Total Gifts',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${_gifts.length}',
                              style: AppTextStyles.headlineMedium.copyWith(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (_gifts.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [AppColors.electricBlue, AppColors.cyan],
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${_gifts.fold<int>(0, (sum, gift) => sum + gift.value)} coins',
                            style: AppTextStyles.labelMedium.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                // Action buttons
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          text: 'Add Gift',
                          onPressed: _addVirtualGift,
                          type: AppButtonType.gradient,
                          gradientColors: [AppColors.electricBlue, AppColors.cyan],
                          icon: const Icon(Icons.add_circle_outline, color: Colors.white, size: 20),
                          isFullWidth: true,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppButton(
                          text: 'Share Gift',
                          onPressed: _shareVirtualGift,
                          type: AppButtonType.gradient,
                          gradientColors: [AppColors.pink, AppColors.magenta],
                          icon: const Icon(Icons.share, color: Colors.white, size: 20),
                          isFullWidth: true,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Gifts list or empty state
                Expanded(child: _gifts.isEmpty ? _buildEmptyState() : _buildGiftsList()),
              ],
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.electricBlue.withOpacity(0.2),
                    AppColors.cyan.withOpacity(0.2),
                  ],
                ),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.card_giftcard_outlined, size: 60, color: AppColors.electricBlue),
            ),
            const SizedBox(height: 24),
            Text(
              'No Virtual Gifts Yet',
              style: AppTextStyles.headlineSmall.copyWith(color: AppColors.textPrimary),
            ),
            const SizedBox(height: 12),
            Text(
              'You haven\'t received any virtual gifts yet.\nTap "Add Gift" to add gifts to your collection.',
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGiftsList() {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
      itemCount: _gifts.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final gift = _gifts[index];
        return _buildGiftCard(gift);
      },
    );
  }

  Widget _buildGiftCard(VirtualGift gift) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(color: AppColors.shadowColor, blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          // Gift icon
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [AppColors.pink, AppColors.magenta]),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                gift.name[0],
                style: AppTextStyles.headlineMedium.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Gift details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  gift.name,
                  style: AppTextStyles.titleMedium.copyWith(color: AppColors.textPrimary),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.monetization_on, size: 14, color: AppColors.cyan),
                    const SizedBox(width: 4),
                    Text(
                      '${gift.value} coins',
                      style: AppTextStyles.bodySmall.copyWith(color: AppColors.cyan),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'From ${gift.senderName}',
                  style: AppTextStyles.labelSmall.copyWith(color: AppColors.textTertiary),
                ),
              ],
            ),
          ),
          // Time
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                _getTimeAgo(gift.receivedAt),
                style: AppTextStyles.labelSmall.copyWith(color: AppColors.textTertiary),
              ),
              const SizedBox(height: 8),
              IconButton(
                icon: Icon(Icons.delete_outline, color: AppColors.error, size: 20),
                onPressed: () {
                  setState(() {
                    _gifts.remove(gift);
                  });
                  AppSnackBar.show(
                    context,
                    message: '${gift.name} removed',
                    type: AppAlertType.info,
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}
