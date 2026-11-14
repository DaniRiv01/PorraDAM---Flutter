import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/porra_repository.dart';
import 'navigation/router.dart';
import 'ui/theme/app_theme.dart';
import 'package:go_router/go_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final router = await createRouter();
  
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PorraRepository()),
      ],
      child: PorraApp(router: router),
    ),
  );
}

class PorraApp extends StatelessWidget {
  final GoRouter router;

  const PorraApp({super.key, required this.router});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Porra DAM',
      theme: AppTheme.lightTheme,
      routerConfig: router,
    );
  }
}
