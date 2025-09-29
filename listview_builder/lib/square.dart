import 'package:flutter/material.dart';

class Square extends StatelessWidget {
  final String data;
  const Square({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment(0, 0),
      width: double.infinity,
      height: 300,
      decoration: BoxDecoration(
        border: Border.all(
          width: 2,
          color: const Color.fromARGB(255, 27, 11, 5),
        ),
        color: Colors.brown,
      ),
      child: Text(
        data,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
          color: Colors.white,
        ),
      ),
    );
  }
}
