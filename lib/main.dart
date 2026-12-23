import 'package:flutter/material.dart';
import 'package:news_app/core/datasource/local_data/storage_manager.dart';
import 'package:news_app/core/theme/light_theme.dart';
import 'package:news_app/feature/auth/login_screen.dart';
import 'package:news_app/feature/main/main_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageManager().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: lightTheme,
      home: MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
