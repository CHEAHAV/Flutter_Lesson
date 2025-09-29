import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io'; // Add this import for File class

void main() {
  runApp(MyApp());
}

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
  File? _image; // Declare the image variable

  // Move this function INSIDE the _HomePageState class
  Future<void> getImagefromCamera() async {
    final image = await ImagePicker().pickImage(
      source: ImageSource.camera, 
      imageQuality: 100,
    );
    
    if (image != null) { // Add null check
      setState(() {
        _image = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Gallery"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      // Add a button to trigger the camera
      floatingActionButton: FloatingActionButton(
        onPressed: getImagefromCamera,
        child: Icon(Icons.camera),
      ),
      // Display the image if available
      body: _image != null 
          ? Image.file(_image!)
          : Center(child: Text("No image selected")),
    );
  }
}