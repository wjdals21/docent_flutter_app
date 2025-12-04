// 앱 전체 시작 / 이동 관리
import 'package:flutter/material.dart';
import 'screens/artwork_list_screen.dart';

void main() {
  runApp(const DocentApp());
}

class DocentApp extends StatelessWidget {
  const DocentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI 도슨트',
      theme: ThemeData(
  scaffoldBackgroundColor: Colors.white,
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
  useMaterial3: true,
),
      home: const ArtworkListScreen(),
    );
  }
}