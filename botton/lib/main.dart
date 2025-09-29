import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => (runApp(MyApp()));

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
    );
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
        title: Text("Button"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: (){}, child: Text("ElevatedButton")),
            TextButton(onPressed: (){}, child: Text("TextButton")),
            IconButton(onPressed: ()=>(), icon: Icon(Icons.search), color: Colors.blue,),
            CupertinoButton(color: Colors.blue,child: Text("CupertinoButton"), onPressed: (){}),
            MaterialButton(color: Colors.blue,onPressed: (){}, child: Text("MaterialButton")),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){},
        tooltip: "Increasment",
        child: Icon(Icons.text_increase),
      ),
      bottomNavigationBar: BottomNavigationBar(items: [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorite"),
      ]),
    );
  }
}
