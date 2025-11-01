import 'package:flutter/material.dart';
import 'core/constants/app_strings.dart';
import 'core/routes/route_generator.dart';

class Live extends StatefulWidget {
  const Live({super.key});

  @override
  State<Live> createState() => _LiveState();
}

class _LiveState extends State<Live> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      routerConfig: RouteGenerator.router,
    );
  }
}
