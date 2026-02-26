import 'package:advicer/2_application/core/services/theme_service.dart';
import 'package:advicer/2_application/pages/advice/advicer_page.dart';
import 'package:advicer/injection.dart' as di; // di =  dependency injection
import 'package:advicer/theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeService(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeService>(
      builder: (context, themeService, _) {
        AppTheme theme = AppTheme(context);
        return MaterialApp(
          themeMode: themeService.isDarkModeOn
              ? ThemeMode.dark
              : ThemeMode.light,
          theme: theme.light(),
          darkTheme: theme.dark(),
          home: AdvicerPageWrapped(),
          // routes: {'/root': (context) => RootBottomNavigation()},
        );
      },
    );
  }
}
