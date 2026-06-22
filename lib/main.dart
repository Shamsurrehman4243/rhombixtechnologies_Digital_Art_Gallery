import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'firebase_options.dart';

import 'providers/theme_provider.dart';
import 'core/themes/app_theme.dart';
import 'core/routes/app_router.dart';

import 'screens/splash/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await FirebaseMessaging.instance.requestPermission();

  final token = await FirebaseMessaging.instance.getToken();

  if (token != null) {
    debugPrint("FCM initialized");
  }

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dark = ref.watch(themeProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "Digital Art Gallery",

      themeMode: dark ? ThemeMode.dark : ThemeMode.light,

      theme: AppTheme.light,

      darkTheme: AppTheme.dark,

      routes: AppRouter.routes,

      home: const SplashScreen(),

      themeAnimationDuration: const Duration(milliseconds: 300),

      themeAnimationCurve: Curves.ease,
    );
  }
}
