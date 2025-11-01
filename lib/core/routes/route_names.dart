class RouteNames {
  RouteNames._();
  static const String root = '/';
  static const String splash = '/splash';
  static const String login = '/login';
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
