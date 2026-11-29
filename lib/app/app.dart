import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'router.dart';
import 'tema.dart';

class PorraApp extends ConsumerWidget {
  const PorraApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    return MaterialApp.router(
      title: 'Porra DAM',
      debugShowCheckedModeBanner: false,
      theme: temaPorra(),
      routerConfig: router,
    );
  }
}
