import 'dart:convert';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '/core/services/deep_link_service.dart';
import '/core/services/local_storage/token_storage.dart';
import 'route_config.dart';
import 'route_names.dart';
import '/presentation/splash_screen.dart';
import '/core/shared/widgets/page_transition_widget.dart';
import '/presentation/screens/main_tab_screen.dart';
import '/presentation/screens/home_screen.dart';
import '/presentation/screens/favorites_screen.dart';
import '/presentation/screens/live_screen.dart';
import '/presentation/screens/chat_screen.dart';
import '/presentation/screens/profile_screen.dart';
import '/presentation/screens/gift_screen.dart';
import '/presentation/screens/vip_member_screen.dart';
import '/presentation/screens/block_list_screen.dart';
import '/presentation/screens/terms_conditions_screen.dart';
import '/presentation/screens/privacy_policy_screen.dart';
import '/presentation/screens/room_call_screen.dart';
import '/presentation/login_screen.dart';

// Use the DeepLinkService navigatorKey for navigation and deep linking
final GlobalKey<NavigatorState> rootNavigatorKey = DeepLinkService.navigatorKey;

class RouteGenerator {
  static Future<bool> _isAuthenticated() async {
    final userData = await TokenStorage.getUserData();
    if (userData == null || userData.isEmpty) {
      debugPrint('User is not authenticated');
      return false;
    } else {
      if (jsonDecode(userData)['isVerified'] == false) {
        debugPrint('User is not verified');
        return false;
      }

      ///print
      debugPrint("User data found: $userData");
      final String? userToken = await TokenStorage.getRefreshToken();
      if (userToken != null) {
        debugPrint("User data found: $userToken");
        return true;
      }
      // No refresh token found. Treat as not authenticated.
      debugPrint('No refresh token present. User is not authenticated');
      await TokenStorage.clearAll();
      return false;
    }
  }

  static final GoRouter router = GoRouter(
    initialLocation: RouteNames.splash,
    debugLogDiagnostics: kDebugMode,

    redirect: (BuildContext context, GoRouterState state) async {
      final String location = state.matchedLocation;
      final bool isAuthenticated = await _isAuthenticated();
      if (isAuthenticated && (location == RouteNames.splash)) {
        // debugPrint('Redirecting from splash/onboarding to home');
        // return '${RouteNames.mainTab}/${RouteNames.home}';
      }
      if (location == RouteNames.splash) {
        debugPrint('Redirecting from splash to onboarding');
        return null;
      }

      if (!isAuthenticated && RouteConfig.requiresAuth(location)) {
        debugPrint('Redirecting to login from unauthenticated route: $location cation');
        return RouteNames.login;
      }

      return null;
    },
    navigatorKey: rootNavigatorKey,
    routes: [
      GoRoute(
        path: RouteNames.splash,
        name: RouteNames.splash.name,
        pageBuilder: (BuildContext context, GoRouterState state) {
          return buildPageWithTransition(key: state.pageKey, child: const SplashScreen());
        },
      ),
      GoRoute(
        path: RouteNames.login,
        name: RouteNames.login.name,
        pageBuilder: (BuildContext context, GoRouterState state) {
          return buildPageWithTransition(key: state.pageKey, child: const LoginScreen());
        },
      ),
      GoRoute(
        path: RouteNames.gift,
        name: RouteNames.gift.name,
        pageBuilder: (BuildContext context, GoRouterState state) {
          return buildPageWithTransition(key: state.pageKey, child: const GiftScreen());
        },
      ),
      GoRoute(
        path: RouteNames.vipMember,
        name: RouteNames.vipMember.name,
        pageBuilder: (BuildContext context, GoRouterState state) {
          return buildPageWithTransition(key: state.pageKey, child: const VipMemberScreen());
        },
      ),
      GoRoute(
        path: RouteNames.blockList,
        name: RouteNames.blockList.name,
        pageBuilder: (BuildContext context, GoRouterState state) {
          return buildPageWithTransition(key: state.pageKey, child: const BlockListScreen());
        },
      ),
      GoRoute(
        path: RouteNames.termsConditions,
        name: RouteNames.termsConditions.name,
        pageBuilder: (BuildContext context, GoRouterState state) {
          return buildPageWithTransition(key: state.pageKey, child: const TermsConditionsScreen());
        },
      ),
      GoRoute(
        path: RouteNames.privacyPolicy,
        name: RouteNames.privacyPolicy.name,
        pageBuilder: (BuildContext context, GoRouterState state) {
          return buildPageWithTransition(key: state.pageKey, child: const PrivacyPolicyScreen());
        },
      ),
      GoRoute(
        path: RouteNames.roomCall,
        name: RouteNames.roomCall.name,
        pageBuilder: (BuildContext context, GoRouterState state) {
          final extra = state.extra as Map<String, dynamic>?;
          return buildPageWithTransition(
            key: state.pageKey,
            child: RoomCallScreen(
              roomName: extra?['roomName'] ?? 'Live Room',
              hostName: extra?['hostName'] ?? 'Unknown Host',
            ),
          );
        },
      ),
      // Shell route that holds the bottom tab navigation
      ShellRoute(
        builder: (context, state, child) => MainTabScreen(child: child),
        routes: [
          GoRoute(
            path: RouteNames.home,
            name: RouteNames.home.name,
            pageBuilder: (context, state) =>
                buildPageWithTransition(key: state.pageKey, child: const HomeScreen()),
          ),
          GoRoute(
            path: RouteNames.favorites,
            name: RouteNames.favorites.name,
            pageBuilder: (context, state) =>
                buildPageWithTransition(key: state.pageKey, child: const FavoritesScreen()),
          ),
          GoRoute(
            path: RouteNames.live,
            name: RouteNames.live.name,
            pageBuilder: (context, state) =>
                buildPageWithTransition(key: state.pageKey, child: const LiveScreen()),
          ),
          GoRoute(
            path: RouteNames.chat,
            name: RouteNames.chat.name,
            pageBuilder: (context, state) =>
                buildPageWithTransition(key: state.pageKey, child: const ChatScreen()),
          ),
          GoRoute(
            path: RouteNames.profile,
            name: RouteNames.profile.name,
            pageBuilder: (context, state) =>
                buildPageWithTransition(key: state.pageKey, child: const ProfileScreen()),
          ),
        ],
      ),
    ],

    errorBuilder: (context, state) =>
        ErrorScreen(errorMessage: state.error?.toString(), currentLocation: state.matchedLocation),
  );
}

class ErrorScreen extends StatelessWidget {
  final String? errorMessage;
  final String? currentLocation;

  const ErrorScreen({super.key, this.errorMessage, this.currentLocation});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Error'),
        leading: IconButton(
          icon: const Icon(Icons.home),
          onPressed: () => context.go(RouteNames.splash),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 80, color: Colors.red),
              const SizedBox(height: 24),
              const Text(
                'Oops! Something went wrong',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              if (errorMessage != null) ...[
                Text(
                  errorMessage!,
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
              ],
              if (currentLocation != null && kDebugMode) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Location: $currentLocation',
                    style: const TextStyle(fontSize: 12, fontFamily: 'monospace'),
                  ),
                ),
                const SizedBox(height: 16),
              ],
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => context.go(RouteNames.splash),
                    icon: const Icon(Icons.home),
                    label: const Text('Go Home'),
                  ),
                  const SizedBox(width: 16),
                  TextButton.icon(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Go Back'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
