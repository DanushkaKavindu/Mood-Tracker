import 'package:flutter/material.dart';
import 'package:moodcalender/moodcalender.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mood Calender',
      theme: ThemeData(useMaterial3: true),
      home: const Moodcalender(),
    );
  }
}