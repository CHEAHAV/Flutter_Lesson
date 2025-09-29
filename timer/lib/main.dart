import 'dart:async';

import 'package:flutter/material.dart';

void main() => (runApp(MyApp()));

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage(), debugShowCheckedModeBanner: false);
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int countDown = 5;

  void _runTime() {
    Timer.periodic(Duration(seconds: 1), (timer) {
      if (countDown > 0) {
        setState(() {
          countDown--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment(0, 0),
              width: double.infinity,
              color: Colors.blue,
              child: Text(
                (countDown == 0) ? "End" : countDown.toString(),
                style: TextStyle(fontSize: 30, color: Colors.white),
              ),
            ),
          ),
          MaterialButton(
            onPressed: _runTime,
            color: Colors.red,
            child: Text("Run time"),
          ),
          SizedBox(height: 200),
        ],
      ),
    );
  }
}
