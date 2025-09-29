import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int numberOfTimeTap = 0;

  void _increasNumber() {
    setState(() {
      numberOfTimeTap++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: Container(
                alignment: Alignment(0, 0),
                width: double.infinity,
                decoration: BoxDecoration(color: Colors.blue),
                child: Text(
                  "Tap  $numberOfTimeTap  time",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
            SizedBox(height: 30),
            GestureDetector(
              onTap: _increasNumber,
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(18),
                child: Container(
                  alignment: Alignment(0, 0),
                  width: 300,
                  height: 300,
                  decoration: BoxDecoration(color: Colors.red),
                  child: Text(
                    "Tep hear",
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
