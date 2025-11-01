import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:live/core/shared/widgets/widgets.dart';

import '../core/routes/route_names.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AppButton(
          onPressed: () => context.goNamed(RouteNames.home),
          text: ("Continue with Google"),
        ),
      ),
    );
  }
}
