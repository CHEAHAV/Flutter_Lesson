import 'package:flutter/material.dart';
import 'package:listview_builder/circle.dart';
import 'package:listview_builder/square.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage(), debugShowCheckedModeBanner: false);
  }
}

class HomePage extends StatelessWidget {
  final List _sqdata = ['sq1', 'sq2', 'sq3', 'sq4', 'sq5'];
  final List _ccdata = ['cc1', 'cc2', 'cc3', 'cc4', 'cc5'];
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 300,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _ccdata.length,
              itemBuilder: (context, index) {
                return Circle(cc: _ccdata[index]);
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _sqdata.length,
              itemBuilder: (context, index) {
                return Square(data: _sqdata[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
