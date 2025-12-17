import 'package:flutter/material.dart';

import '../core/core.dart';

class GithubMobileApp extends StatelessWidget {
  const GithubMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Github Mobile',
      theme: ThemeData(
        colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: Colors.white,
          onPrimary: Colors.blue,
          secondary: Colors.blue,
          onSecondary: Color(0x84026593),
          error: Colors.white,
          onError: Colors.red,
          surface: Colors.white,
          onSurface: Colors.black,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.blue
          )
        )
      ),
      routerConfig: AppRoute.router,
    );
  }
}
