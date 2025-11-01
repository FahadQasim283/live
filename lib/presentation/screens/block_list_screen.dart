import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/text_styles.dart';
import '../../core/models/blocked_user.dart';
import '../../core/shared/widgets/widgets.dart';

class BlockListScreen extends StatefulWidget {
  const BlockListScreen({super.key});

  @override
  State<BlockListScreen> createState() => _BlockListScreenState();
}

class _BlockListScreenState extends State<BlockListScreen> {
  List<BlockedUser> _blockedUsers = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadBlockedUsers();
  }

  void _loadBlockedUsers() {
    setState(() {
      _isLoading = true;
    });

    // Simulate loading - in real app, fetch from API
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _blockedUsers = BlockedUser.getDummyBlockedUsers();
          _isLoading = false;
        });
      }
    });
  }

  void _unblockUser(BlockedUser user) {
    AppAlertDialog.show(
      context,
      title: 'Unblock User',
      message: 'Are you sure you want to unblock ${user.name}?',
      type: AppAlertType.warning,
      confirmText: 'Unblock',
      cancelText: 'Cancel',
      onConfirm: () {
        Navigator.of(context).pop();
        setState(() {
          _blockedUsers.remove(user);
        });
        AppSnackBar.show(
          context,
          message: '${user.name} has been unblocked',
          type: AppAlertType.success,
        );
      },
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
          'Blocked Users',
          style: AppTextStyles.titleLarge.copyWith(color: AppColors.textPrimary),
        ),
        centerTitle: true,
        actions: [
          if (_blockedUsers.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [AppColors.error, AppColors.hotPink]),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${_blockedUsers.length}',
                    style: AppTextStyles.labelMedium.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _blockedUsers.isEmpty
          ? _buildEmptyState()
          : _buildBlockedUsersList(),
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
                  colors: [AppColors.success.withOpacity(0.2), AppColors.cyan.withOpacity(0.2)],
                ),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.check_circle_outline, size: 60, color: AppColors.success),
            ),
            const SizedBox(height: 24),
            Text(
              'No Blocked Users',
              style: AppTextStyles.headlineSmall.copyWith(color: AppColors.textPrimary),
            ),
            const SizedBox(height: 12),
            Text(
              'You haven\'t blocked anyone yet.\nYour block list is empty.',
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBlockedUsersList() {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _blockedUsers.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final user = _blockedUsers[index];
        return _buildBlockedUserTile(user);
      },
    );
  }

  Widget _buildBlockedUserTile(BlockedUser user) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(color: AppColors.shadowColor, blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.error, width: 2),
            boxShadow: [
              BoxShadow(
                color: AppColors.error.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ClipOval(
            child: Image.network(
              user.profileImage,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: AppColors.surfaceLight,
                  child: const Icon(Icons.person, size: 28),
                );
              },
            ),
          ),
        ),
        title: Text(
          user.name,
          style: AppTextStyles.titleSmall.copyWith(color: AppColors.textPrimary),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              user.userId,
              style: AppTextStyles.labelSmall.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.block, size: 12, color: AppColors.error),
                const SizedBox(width: 4),
                Text(
                  'Blocked ${_getTimeAgo(user.blockedAt)}',
                  style: AppTextStyles.labelSmall.copyWith(color: AppColors.textTertiary),
                ),
              ],
            ),
          ],
        ),
        trailing: AppButton(
          text: 'Unblock',
          onPressed: () => _unblockUser(user),
          type: AppButtonType.outline,
          size: AppButtonSize.small,
          backgroundColor: AppColors.error,
          textColor: AppColors.error,
        ),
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
