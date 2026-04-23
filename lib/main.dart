import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reminder_app/provider/reminder_provider/reminder_provider.dart';
import 'package:reminder_app/view/splash/splash_screen.dart';

void main() {
  runApp(
    // 3. Wrap the app here
    ChangeNotifierProvider(
      create: (context) => ReminderProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}
