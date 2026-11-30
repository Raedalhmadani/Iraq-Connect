
import 'package:flutter/material.dart';

void main() {
  runApp(const IraqConnectApp());
}

class IraqConnectApp extends StatelessWidget {
  const IraqConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Iraq Connect',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF071B16),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00B879),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const Scaffold(
        body: Center(
          child: Text(
            'Iraq Connect',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF63E6B2),
            ),
          ),
        ),
      ),
    );
  }
}
