import 'package:flutter/material.dart';
import 'package:pageview/firstpage.dart';
import 'package:pageview/secoundpage.dart';
import 'package:pageview/thirdpage.dart';

void main() => (runApp(MyApp()));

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
  HomePage({super.key});

  final _pageControll = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageControll,
        scrollDirection: Axis.vertical,
        children: [
          FirstPage(),
          SecoundPage(),
          ThirdPage(),
        ],
      ),
    );
  }
}
