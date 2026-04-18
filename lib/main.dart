import 'package:flutter/material.dart';
import 'pages/bai01.dart';
import 'pages/bai02.dart';
import 'pages/bai03.dart';
import 'pages/bai04.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Multimedia App',
      theme: ThemeData(primarySwatch: Colors.purple),
      home: const Bai1MediaPickerPage(),
      //home: const Bai2PhotoPreviewPage(),
      //home: const Bai3VideoPage(),
      //home: const Bai4AudioPage(),
    );
  }
}