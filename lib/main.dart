import 'package:flutter/material.dart';

void main() {
  runApp(const PoplyApp());
}

class PoplyApp extends StatelessWidget {
  const PoplyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Poply',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(child: Text('Poply ✦', style: TextStyle(fontSize: 32))),
      ),
    );
  }
}
