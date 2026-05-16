import 'package:flutter/material.dart';
import 'package:task5_flutter/task5.dart';

void main() {
  runApp(Section5());
}

class Section5 extends StatelessWidget {
  const Section5({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FlutterUITask(),
    );
  }
}
