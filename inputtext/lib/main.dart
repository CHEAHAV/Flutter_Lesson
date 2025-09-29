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
  final _textcontroll = TextEditingController();
  String data = "";

  void _post() {
    setState(() {
      data = _textcontroll.text;
      _textcontroll.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              height: 300,
              color: Colors.amber,
              child: Text(data),
            ),
            SizedBox(height: 50),
            TextField(
              controller: _textcontroll,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Wath's your mind",
                suffixIcon: IconButton(
                  onPressed: _textcontroll.clear,
                  icon: Icon(Icons.cancel),
                ),
              ),
            ),
            MaterialButton(
              onPressed: _post,
              color: Colors.blue,
              child: Text("Post"),
            ),
          ],
        ),
      ),
    );
  }
}
