import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/text_styles.dart';
import '../../core/models/user_profile.dart';
import '../../core/shared/widgets/widgets.dart';
import '../../core/routes/route_names.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final UserProfile _currentUser = UserProfile.getCurrentUser();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: false,
            pinned: true,
            backgroundColor: AppColors.surface,
            flexibleSpace: FlexibleSpaceBar(
              title: Text('Profile', style: AppTextStyles.titleLarge),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings_outlined, color: Colors.white),
                onPressed: () {},
              ),
            ],
          ),

          // Profile Header
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.surface, AppColors.surfaceLight],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.electricBlue.withOpacity(0.3), width: 1),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadowColor,
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Profile Image with VIP Badge
                  Stack(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.electricBlue, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.electricBlue.withOpacity(0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.network(
                            _currentUser.profileImage,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: AppColors.surfaceLight,
                                child: const Icon(Icons.person, size: 50),
                              );
                            },
                          ),
                        ),
                      ),
                      if (_currentUser.isVipMember)
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: [AppColors.pink, AppColors.magenta]),
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.background, width: 2),
                            ),
                            child: const Icon(
                              Icons.workspace_premium,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Name
                  Text(
                    _currentUser.name,
                    style: AppTextStyles.headlineSmall.copyWith(color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 4),

                  // User ID
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.electricBlue.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _currentUser.userId,
                      style: AppTextStyles.labelMedium.copyWith(
                        color: AppColors.cyan,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Stats Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatItem(
                        _formatNumber(_currentUser.followers),
                        'Followers',
                        Icons.people,
                      ),
                      Container(width: 1, height: 40, color: AppColors.border),
                      _buildStatItem(
                        _formatNumber(_currentUser.following),
                        'Following',
                        Icons.person_add,
                      ),
                      Container(width: 1, height: 40, color: AppColors.border),
                      _buildStatItem(_currentUser.blocked.toString(), 'Blocked', Icons.block),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Menu Items
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 8),
                _buildMenuSection('Account Features', [
                  _buildMenuItem(
                    icon: Icons.card_giftcard,
                    title: 'Gift',
                    subtitle: 'Send gifts to your favorite streamers',
                    gradient: [AppColors.pink, AppColors.magenta],
                    onTap: () {
                      context.push(RouteNames.gift);
                    },
                  ),
                  _buildMenuItem(
                    icon: Icons.workspace_premium,
                    title: 'VIP Member',
                    subtitle: 'Unlock premium features',
                    gradient: [AppColors.magenta, AppColors.pink],
                    showBadge: _currentUser.isVipMember,
                    badgeText: 'Active',
                    onTap: () {
                      context.push(RouteNames.vipMember);
                    },
                  ),
                  _buildMenuItem(
                    icon: Icons.stars,
                    title: 'Member',
                    subtitle: 'View membership details',
                    gradient: AppColors.cyanGradient,
                    onTap: () {
                      _showComingSoonDialog(context, 'Member');
                    },
                  ),
                ]),
                const SizedBox(height: 16),
                _buildMenuSection('Settings', [
                  _buildMenuItem(
                    icon: Icons.edit,
                    title: 'Update Profile',
                    subtitle: 'Edit your profile information',
                    gradient: AppColors.blueGradient,
                    onTap: () {
                      _showComingSoonDialog(context, 'Update Profile');
                    },
                  ),
                  _buildMenuItem(
                    icon: Icons.block,
                    title: 'Block',
                    subtitle: 'Manage blocked users',
                    gradient: [AppColors.warning, AppColors.error],
                    showBadge: _currentUser.blocked > 0,
                    badgeText: _currentUser.blocked.toString(),
                    onTap: () {
                      context.push(RouteNames.blockList);
                    },
                  ),
                ]),
                const SizedBox(height: 16),
                _buildMenuSection('Legal', [
                  _buildMenuItem(
                    icon: Icons.description_outlined,
                    title: 'Terms & Conditions',
                    subtitle: 'Read our terms of service',
                    gradient: [AppColors.cyan, AppColors.electricBlue],
                    onTap: () {
                      context.push(RouteNames.termsConditions);
                    },
                  ),
                  _buildMenuItem(
                    icon: Icons.privacy_tip_outlined,
                    title: 'Privacy Policy',
                    subtitle: 'How we protect your data',
                    gradient: [AppColors.electricBlue, AppColors.cyan],
                    onTap: () {
                      context.push(RouteNames.privacyPolicy);
                    },
                  ),
                ]),
                const SizedBox(height: 16),
                _buildMenuSection('Danger Zone', [
                  _buildMenuItem(
                    icon: Icons.logout,
                    title: 'Logout',
                    subtitle: 'Sign out from your account',
                    gradient: [AppColors.textTertiary, AppColors.textSecondary],
                    onTap: () {
                      _showLogoutDialog(context);
                    },
                  ),
                  _buildMenuItem(
                    icon: Icons.delete_forever,
                    title: 'Delete Account',
                    subtitle: 'Permanently delete your account',
                    gradient: [AppColors.error, AppColors.hotPink],
                    onTap: () {
                      _showDeleteAccountDialog(context);
                    },
                  ),
                ]),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label, IconData icon) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: AppColors.electricBlue),
            const SizedBox(width: 6),
            Text(
              value,
              style: AppTextStyles.titleMedium.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(label, style: AppTextStyles.labelSmall.copyWith(color: AppColors.textTertiary)),
      ],
    );
  }

  Widget _buildMenuSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Text(
            title,
            style: AppTextStyles.titleSmall.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border, width: 1),
          ),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required List<Color> gradient,
    required VoidCallback onTap,
    bool showBadge = false,
    String? badgeText,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Icon with gradient background
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: gradient,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: gradient.first.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(icon, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 16),
              // Title and subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.titleSmall.copyWith(color: AppColors.textPrimary),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: AppTextStyles.labelSmall.copyWith(color: AppColors.textTertiary),
                    ),
                  ],
                ),
              ),
              // Badge or arrow
              if (showBadge && badgeText != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: gradient),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    badgeText,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              else
                Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.textTertiary),
            ],
          ),
        ),
      ),
    );
  }

  void _showComingSoonDialog(BuildContext context, String feature) {
    AppAlertDialog.show(
      context,
      title: feature,
      message: 'This feature is coming soon! Stay tuned for updates.',
      type: AppAlertType.info,
      confirmText: 'Got it',
    );
  }

  void _showLogoutDialog(BuildContext context) {
    AppAlertDialog.show(
      context,
      title: 'Logout',
      message: 'Are you sure you want to logout from your account?',
      type: AppAlertType.warning,
      confirmText: 'Logout',
      cancelText: 'Cancel',
      onConfirm: () {
        Navigator.of(context).pop();
        AppSnackBar.show(context, message: 'Logged out successfully', type: AppAlertType.success);
        // Add logout logic here
      },
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    AppAlertDialog.show(
      context,
      title: 'Delete Account',
      message:
          'Are you sure you want to permanently delete your account? This action cannot be undone and all your data will be lost.',
      type: AppAlertType.error,
      confirmText: 'Delete',
      cancelText: 'Cancel',
      onConfirm: () {
        Navigator.of(context).pop();
        // Show second confirmation
        _showFinalDeleteConfirmation(context);
      },
    );
  }

  void _showFinalDeleteConfirmation(BuildContext context) {
    AppAlertDialog.show(
      context,
      title: 'Final Confirmation',
      message: 'Type "DELETE" to confirm permanent account deletion.',
      type: AppAlertType.error,
      confirmText: 'Confirm',
      cancelText: 'Cancel',
      onConfirm: () {
        Navigator.of(context).pop();
        AppSnackBar.show(
          context,
          message: 'Account deletion request submitted',
          type: AppAlertType.info,
        );
        // Add account deletion logic here
      },
    );
  }

  String _formatNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    }
    return number.toString();
  }
}
