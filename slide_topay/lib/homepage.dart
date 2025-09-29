import 'package:flutter/material.dart';
import 'package:slide_to_act/slide_to_act.dart';

class MyHomepage extends StatefulWidget {
  const MyHomepage({super.key});

  @override
  State<MyHomepage> createState() => _MyHomepageState();
}

class _MyHomepageState extends State<MyHomepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyanAccent[100],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SlideAction(
            borderRadius: 24,
            //shadow
            elevation: 10,
            innerColor: Colors.cyan,
            outerColor: Colors.cyan[200],
            sliderButtonIcon: Icon(Icons.payment),
            text: "Slide to pay",
            textStyle: TextStyle(
              fontSize: 24,
              color: Colors.cyan[500],
              fontWeight: FontWeight.bold,
            ),
            sliderRotate: false,
            onSubmit: () {
              //method
            },
          ),
        ),
      ),
    );
  }
}
