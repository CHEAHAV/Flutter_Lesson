import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';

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
    return Scaffold(
      appBar: AppBar(
        title: Text("Slide Image"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: ImageSlideshow(
          width: double.infinity,
          height: 600,
          initialPage: 0,
          indicatorColor: Colors.blue,
          indicatorBackgroundColor: Colors.grey,
          autoPlayInterval: 1000,
          isLoop: true,
          children: [
            Image.asset('assets/images/img01.jpg', fit: BoxFit.cover),
            Image.asset('assets/images/img02.jpg', fit: BoxFit.cover),
            Image.asset('assets/images/img03.jpg', fit: BoxFit.cover),
            Image.asset('assets/images/img04.jpg', fit: BoxFit.cover),
            Image.asset('assets/images/img05.jpg', fit: BoxFit.cover),
            Image.asset('assets/images/img06.jpg', fit: BoxFit.cover),
          ],
        ),
      ),
    );
  }
}
