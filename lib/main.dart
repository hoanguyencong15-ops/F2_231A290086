import 'package:flutter/material.dart';

import 'pages/login_page.dart';

void main() => runApp(const MyApp());

/// Ứng dụng Lab F2 – Cổng thực hành LTDD.
///
/// [ThemeMode] được giữ trong State của [MyApp] (bài nâng cao NC1) và
/// truyền callback đổi sáng/tối xuống các màn hình con.
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  static const Color _mauGoc = Color(0xFF0468D7);

  ThemeMode _cheDoGiaoDien = ThemeMode.light;

  void _doiCheDoGiaoDien() {
    setState(() {
      _cheDoGiaoDien = _cheDoGiaoDien == ThemeMode.dark
          ? ThemeMode.light
          : ThemeMode.dark;
    });
  }

  ThemeData _taoGiaoDien(Brightness brightness) {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: _mauGoc,
        brightness: brightness,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'F2_231A290086',
      debugShowCheckedModeBanner: false,
      themeMode: _cheDoGiaoDien,
      theme: _taoGiaoDien(Brightness.light),
      darkTheme: _taoGiaoDien(Brightness.dark),
      home: LoginPage(onDoiGiaoDien: _doiCheDoGiaoDien),
    );
  }
}
