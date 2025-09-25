import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Color primaryRed = Colors.red[700]!;
    final Color textOnPrimaryRed = Colors.white;

    return MaterialApp(
      title: 'GRC Website',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
        appBarTheme: AppBarTheme(
          backgroundColor: primaryRed,
          foregroundColor: textOnPrimaryRed,
          elevation: 1,
          centerTitle: true,
        ),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),

      home: HomePage(),

    );
  }
}

