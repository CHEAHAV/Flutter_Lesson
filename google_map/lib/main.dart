import 'package:flutter/material.dart';
import 'package:google_map/pages/map_page.dart';

void main() => (runApp(MyApp()));

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: GoogleMapPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
