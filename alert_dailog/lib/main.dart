import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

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
  void _showDailog() {
    showDialog(
      context: context,
      builder: (context) {
        return CupertinoAlertDialog(
          title: Text("S N O O P Y"),
          content: Text("content, show more data"),
          actions: [
            MaterialButton(onPressed: (){},
            child: Text("Cancel"),),
            
            MaterialButton(onPressed: (){},
            child: Text("OK"),),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: MaterialButton(
          onPressed:_showDailog,
          color: Colors.blue,
          child: Text("S H O W D A I L O G "),
        ),
      ),
    );
  }
}
