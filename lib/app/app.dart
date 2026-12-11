import 'package:flutter/material.dart';
import 'package:gharkhoj/app/theme/app.theme.dart';
import 'package:gharkhoj/features/splash/presentation/pages/splash_page.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GharKhoj',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: SplashPage(),

     
      
    );
  }
}