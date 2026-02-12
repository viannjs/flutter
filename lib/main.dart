import 'package:flutter/material.dart';
import 'package:tugas2/todo_page.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'praktek1',
      home: const TodoPageV2(),
    );
  }
}