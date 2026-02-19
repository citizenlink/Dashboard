import 'package:flutter/material.dart';

import '../core/routing/app_router.dart';
import '../core/theme/app_theme.dart';

class CitizenLinkApp extends StatelessWidget {
  const CitizenLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Citizen Link',
      theme: AppTheme.coreTheme,
      darkTheme: AppTheme.partyAccentTheme,
      initialRoute: AppRouter.splash,
      routes: AppRouter.routes,
    );
  }
}
