import 'package:flutter/material.dart';
import 'list.dart';

void main() => (runApp(MyApp()));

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
    return Scaffold(
      appBar: AppBar(
        title: Text("GridView Count"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: GridView.count(
        //number of column
        crossAxisCount: 5,
        //spacing of row
        mainAxisSpacing: 2,
        //spacing of column
        crossAxisSpacing: 2,
        children: List.generate(list.length, (index) {
          return Center(
            child: Card(
              color: Colors.grey,
              child: Container(
                height: 100,
                width: 100,
                //center text
                alignment: Alignment.center,
                child: Text(
                  list[index].toString(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.red,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
