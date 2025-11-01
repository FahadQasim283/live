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

  // We compute the active tab from the incoming shell child in build()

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
    // Determine active index from the shell child type so external navigation
    // (deep links / direct go calls) update the selected tab correctly.
    int activeIndex = _selectedIndex;
    final child = widget.child;
    if (child is HomeScreen) {
      activeIndex = 0;
    } else if (child is FavoritesScreen) {
      activeIndex = 1;
    } else if (child is LiveScreen) {
      activeIndex = 2;
    } else if (child is ChatScreen) {
      activeIndex = 3;
    } else if (child is ProfileScreen) {
      activeIndex = 4;
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: widget.child,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.transparent,
        elevation: 0,
        shape: CircleBorder(),
        onPressed: () {},
        child: Center(child: Icon(Icons.videocam_outlined, size: 50, color: AppColors.cyan)),
        //params
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: SafeArea(
        top: false,
        child: AnimatedBottomNavigationBar(
          activeIndex: activeIndex,
          icons: [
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
