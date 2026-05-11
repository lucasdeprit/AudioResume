import 'package:flutter/material.dart';
import 'package:ui_components/ui_components.dart';

import 'router/app_router.dart';

class AudioResumeApp extends StatelessWidget {
  const AudioResumeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = buildAppRouter();

    return MaterialApp.router(
      title: 'Audio Resume',
      theme: AppTheme.light(),
      routerConfig: router,
    );
  }
}
