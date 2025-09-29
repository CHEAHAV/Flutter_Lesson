import 'package:flutter/material.dart';
import 'package:tabbar/tabs/account.dart';
import 'package:tabbar/tabs/favorite.dart';
import 'package:tabbar/tabs/home.dart';

void main() => (runApp(MyApp()));

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomeScreen());
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Tabbar"),
          centerTitle: true,
          backgroundColor: Colors.blue,
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: "Home"),
              Tab(icon: Icon(Icons.favorite), text: "Favorite"),
              Tab(icon: Icon(Icons.person), text: "Acount"),
            ],
          ),
        ),
        body: TabBarView(children: [HomePage(), FavoritePage(), AccountPage()]),
      ),
    );
  }
}
