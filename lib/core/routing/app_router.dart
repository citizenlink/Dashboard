import 'package:flutter/material.dart';

class AppRouter {
  const AppRouter._();

  static const splash = '/';
  static const dashboard = '/dashboard';
  static const issues = '/issues';
  static const issueDetail = '/issue-detail';
  static const submitIssue = '/submit-issue';

  static Map<String, WidgetBuilder> get routes => {
        splash: (_) => const _PlaceholderPage(title: 'Splash'),
        dashboard: (_) => const _PlaceholderPage(title: 'Role Dashboard'),
        issues: (_) => const _PlaceholderPage(title: 'Issues'),
        issueDetail: (_) => const _PlaceholderPage(title: 'Issue Detail'),
        submitIssue: (_) => const _PlaceholderPage(title: 'Submit Issue'),
      };
}

class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text(title)),
    );
  }
}
