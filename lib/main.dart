import 'package:flutter/material.dart';
import 'package:kafestudies_mobile/features/home/presentation/screens/splash_screen.dart';

void main() {
  runApp(const KafeStudiesApp());
}

class KafeStudiesApp extends StatefulWidget {
  const KafeStudiesApp({super.key});

  @override
  State<KafeStudiesApp> createState() => _KafeStudiesAppState();
}

class _KafeStudiesAppState extends State<KafeStudiesApp> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'KafeStudies',
        theme: isDarkMode ? darkTheme : lightTheme,
        home: SplashScreen(),);
  }
}





ThemeData lightTheme = ThemeData(brightness: Brightness.light,
    primaryColor: Colors.blue,
    dialogBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(backgroundColor: Colors.blue));
ThemeData darkTheme = ThemeData(brightness: Brightness.dark,
    primaryColor: Colors.blue,
    dialogBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(backgroundColor: Colors.blue));