import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'pages/portfolio_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const KhurramPortfolioApp());
}

class KhurramPortfolioApp extends StatefulWidget {
  const KhurramPortfolioApp({super.key});

  @override
  State<KhurramPortfolioApp> createState() => _KhurramPortfolioAppState();
}

class _KhurramPortfolioAppState extends State<KhurramPortfolioApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Muhammad Khurram Shahzad — Flutter Engineer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: _themeMode,
      home: PortfolioPage(onToggleTheme: _toggleTheme),
    );
  }
}
