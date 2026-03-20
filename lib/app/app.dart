import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'router.dart';
import 'theme/hackzen_theme.dart';

class HackZenApp extends ConsumerWidget {
  const HackZenApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'HackZen',
      debugShowCheckedModeBanner: false,
      theme: HackZenTheme.darkTheme,
      routerConfig: router,
    );
  }
}
