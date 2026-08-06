import 'package:flutter/material.dart';
import 'home_page.dart';
import 'theme.dart';
void main() {
  runApp(const MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ChpiperX',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: purple,
          secondary: cyan,
          surface: surface,
        ),
        fontFamily: 'monospace',
      ),
      home: HomePage(),
    );
  }
}
