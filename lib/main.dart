
import 'package:cafe_management/screens/dashboard_screen.dart';
import 'package:cafe_management/screens/splach_screen.dart';
import 'package:flutter/material.dart';
import 'theme.dart';

void main() {
  runApp(CafeManagementApp());
}

class CafeManagementApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cafe Management',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: DashboardScreen(username: ""),
    );
  }
}
