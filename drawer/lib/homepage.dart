import 'package:drawer/firstpage.dart';
import 'package:drawer/secoundpage.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Container(
          color: Colors.purple,
          child: ListView(
            children: [
              DrawerHeader(
                child: Center(
                  child: Text("L O G O", style: TextStyle(fontSize: 35)),
                ),
              ),
              ListTile(
                onTap: () => Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => FirstPage())),
                leading: Icon(Icons.first_page),
                title: Text("First page"),
              ),

              ListTile(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => SecoundPage()),
                  );
                },
                leading: Icon(Icons.settings_cell_rounded),
                title: Text("Secound page"),
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(backgroundColor: Colors.blue),
    );
  }
}
