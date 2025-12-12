import 'package:flutter/material.dart';
import 'pages/auth/login_page.dart';
import 'utils/theme.dart';

void main() {
  runApp(const NewsPortalApp());
}

class NewsPortalApp extends StatelessWidget {
  const NewsPortalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Portal Berita",
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const LoginPage(),
    );
  }
}
