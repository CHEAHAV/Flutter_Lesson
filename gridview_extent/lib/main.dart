import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    List list = [1, 2, 3, 4, 5, 6];
    return Scaffold(
      appBar: AppBar(
        title: Text("GridView Extent"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: GridView.extent(
        maxCrossAxisExtent: 150,
        children: [
          ...List.generate(list.length, (index) {
            return Card(
              color: Colors.green,
              child: Center(
                child: Text(
                  list[index].toString(),
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
