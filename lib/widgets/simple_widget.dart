import 'package:flutter/material.dart';

class SimpleWidget extends StatelessWidget {
  final String text;

  const SimpleWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue, width: 2),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 18, color: Colors.black87),
        textAlign: TextAlign.center,
      ),
    );
  }
}
