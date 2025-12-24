import 'package:flutter/material.dart';
import 'package:lab06_005/page/index_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
      colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 101, 139, 245)),
      ),
      home: const Myindex(),
    );
  }
}

