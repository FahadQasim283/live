import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '/core/constants/app_colors.dart';
import 'home_screen.dart';
import 'favorites_screen.dart';
import 'live_screen.dart';
import 'chat_screen.dart';
import 'profile_screen.dart';
import '/core/routes/route_names.dart';

class MainTabScreen extends StatefulWidget {
  final Widget child;
  const MainTabScreen({super.key, required this.child});

  @override
  State<MainTabScreen> createState() => _MainTabScreenState();
}

class _MainTabScreenState extends State<MainTabScreen> {
  // Only 4 tabs in bottom nav (Home, Favorites, Chat, Profile)
  // Live screen is accessed via FAB
  static const List<String> _routes = [
    RouteNames.home,
    RouteNames.favorites,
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
    int activeIndex = _selectedIndex;
    final child = widget.child;
    if (child is HomeScreen) {
      activeIndex = 0;
    } else if (child is FavoritesScreen) {
      activeIndex = 1;
    } else if (child is ChatScreen) {
      activeIndex = 2;
    } else if (child is ProfileScreen) {
      activeIndex = 3;
    } else if (child is LiveScreen) {
      // Live screen doesn't highlight any tab
      activeIndex = -1;
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: widget.child,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.surface,
        elevation: 0,
        shape: const CircleBorder(),
        onPressed: () {
          // Navigate to Live screen
          GoRouter.of(context).go(RouteNames.live);
        },
        child: const Center(child: Icon(Icons.videocam_outlined, size: 50, color: AppColors.cyan)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: SafeArea(
        top: false,
        child: AnimatedBottomNavigationBar(
          activeIndex: activeIndex == -1 ? 0 : activeIndex, // Default to home if on live screen
          icons: const [
            Icons.home,
            Icons.favorite_border,
            Icons.chat_bubble_outline,
            Icons.person_outline,
          ],
          onTap: _onTap,
          notchSmoothness: NotchSmoothness.softEdge,
          gapLocation: GapLocation.center,
          backgroundColor: AppColors.surface,
          activeColor: AppColors.electricBlue,
          inactiveColor: AppColors.textTertiary,
        ),
      ),
    );
  }
}
