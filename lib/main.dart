import 'package:flutter/material.dart';
import 'package:restapi/example_2.dart';
import 'package:restapi/example_3.dart';
import 'package:restapi/example_4.dart';
import 'package:restapi/home_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Example4(),
      theme: ThemeData.dark(),
    );
  }
}
