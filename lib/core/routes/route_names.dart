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
