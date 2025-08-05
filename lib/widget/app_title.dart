import 'package:flutter/material.dart';

class AppTitle extends StatelessWidget {
  final String massage;

  const AppTitle({super.key, required this.massage});

  @override
  Widget build(BuildContext context) {
    return Text(
      massage,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }
}
