import 'package:flutter/material.dart';
import 'package:weather_app/screens/mainsc.dart';
import 'package:weather_app/screens/splashsc.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Splashsc());
  }
}
