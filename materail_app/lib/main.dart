import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: HomePage(title: "MaterialApp"),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [
          Icon(Icons.search),
          SizedBox(width: 20),
          Icon(Icons.logout_outlined),
          SizedBox(width: 20),
        ],
      ),
      // body: Center(
      //   child: Text(
      //     "This is a Material App",
      //     style: TextStyle(
      //       fontSize: 20,
      //       color: Colors.red,
      //       fontWeight: FontWeight.bold,
      //     ),
      //   ),
      // ),

      // body: Row(
      //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //   children: [
      //     Text("Hello", style: TextStyle(fontSize: 20, color: Colors.red),),
      //     Text("Flutter", style: TextStyle(fontSize: 20, color: Colors.red),),
      //     Text("App", style: TextStyle(fontSize: 20, color: Colors.red))
      //   ],
      // ),


      // body: Center(
      //   child: Container(
      //     width: 200,
      //     height: 200,
      //     color: Colors.blue,
      //     child: Center(
      //       child: Text("Center box", style: TextStyle(color: Colors.red, fontSize: 20, fontWeight: FontWeight.bold),),
      //     ),
      //   ),
      // ),

      body: Column(
        children: [
          Expanded(child: Container(
            width: 300,
            color: Colors.blue,
            child: Center(
              child: Text("Box1", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red),),
            ),
          )),
          Expanded(child: Container(
            width: 300,
            color: Colors.red,
            child: Center(
              child: Text("Box 2", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue),),
            ),
          ))
        ],
      ),
    );
  }
}
