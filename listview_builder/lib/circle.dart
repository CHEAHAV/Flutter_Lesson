import 'package:flutter/material.dart';

class Circle extends StatelessWidget {
  final String cc;
  const Circle({super.key, required this.cc});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        alignment: Alignment(0, 0),
        width: 100,
        height: 100,
        decoration: BoxDecoration(color: Colors.pink, shape: BoxShape.circle),
        child: Text(
          cc,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.green,
          ),
        ),
      ),
    );
  }
}
