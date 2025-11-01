import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '/core/constants/app_colors.dart';
import '/core/shared/widgets/convex_navbar.dart';
import '/core/routes/route_names.dart';

/// MainTabScreen acts as the shell for tab navigation. It receives the active
/// route child from GoRouter's ShellRoute and displays the convex bottom bar.
class MainTabScreen extends StatefulWidget {
  final Widget child;
  const MainTabScreen({super.key, required this.child});

  @override
  State<MainTabScreen> createState() => _MainTabScreenState();
}

class _MainTabScreenState extends State<MainTabScreen> {
  static const List<String> _routes = [
    RouteNames.home,
    RouteNames.favorites,
    RouteNames.live,
    RouteNames.chat,
    RouteNames.profile,
  ];

  int _selectedIndex = 0;

  void _onTap(int index) {
    if (index < 0 || index >= _routes.length) return;
    final path = _routes[index];
    GoRouter.of(context).go(path);
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: widget.child,
      bottomNavigationBar: SafeArea(
        top: false,
        child: ConvexBottomBar(
          selectedIndex: _selectedIndex,
          items: [
            ConvexBarItem(icon: Icons.home, label: 'Home'),
            ConvexBarItem(icon: Icons.favorite_border, label: 'Fav'),
            ConvexBarItem(
              icon: Icons.radio_button_checked,
              label: 'Live',
              activeIcon: Icon(Icons.radio_button_checked, color: AppColors.cyan),
            ),
            ConvexBarItem(icon: Icons.chat_bubble_outline, label: 'Chat'),
            ConvexBarItem(icon: Icons.person_outline, label: 'Profile'),
          ],
          onTap: _onTap,
          backgroundColor: AppColors.surface,
          activeColor: AppColors.electricBlue,
          inactiveColor: AppColors.textTertiary,
          height: 72,
          convexRadius: 28,
        ),
      ),
    );
  }
}
