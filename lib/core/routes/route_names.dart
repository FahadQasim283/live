class RouteNames {
  RouteNames._();
  static const String root = '/';
  static const String splash = '/splash';
  static const String login = '/login';
  // Main tab routes
  static const String mainTab = '/app';
  static const String home = '/home';
  static const String favorites = '/favorites';
  static const String live = '/live';
  static const String chat = '/chat';
  static const String profile = '/profile';
  // Feature routes
  static const String gift = '/gift';
  static const String vipMember = '/vip-member';
  static const String blockList = '/block-list';
  static const String termsConditions = '/terms-conditions';
  static const String privacyPolicy = '/privacy-policy';
  static const String roomCall = '/room-call';
}

extension RouteNameExtension on String {
  String get name {
    if (startsWith('/')) {
      return substring(1);
    }
    return this;
  }

  bool get isValidRoute {
    return startsWith('/') && length > 1;
  }

  List<String> get segments {
    if (!startsWith('/')) return [];
    return substring(1).split('/').where((s) => s.isNotEmpty).toList();
  }
}
