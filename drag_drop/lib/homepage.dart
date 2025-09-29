import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List myTiles = [
    'Apple',
    'Book',
    'Car',
    'Door',
    'Eye',
    'Flag',
    'Girl',
    'Hand',
    'Ice-cream',
    'Jelly',
    'Key',
    'Laght',
    'Mount',
    'Nouse',
    'Orange',
    'Pencel',
    'Queen',
    'Rain',
    'Sun',
    'Table',
    'Umpriller',
    'Violin',
    'Watch',
    'Xmas',
    'Yellow',
    'Zoo',
  ];

  String tile = "";

  void updateMyTiles(int oldIndex, int newIndex) {
    setState(() {
      if (oldIndex < newIndex) {
        newIndex--;
      }
      tile = myTiles.removeAt(oldIndex);

      myTiles.insert(newIndex, tile);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Drag and Drop list"),
        centerTitle: true,
        backgroundColor: Colors.cyan[100],
      ),
      body: ReorderableListView(
        children: [
          for (tile in myTiles)
            ListTile(
              key: ValueKey(tile),
              title: Container(
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  border: Border.all(width: 2, color: Colors.black),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black, // The color of the shadow
                      spreadRadius: 2, // The extent to which the shadow spreads
                      blurRadius: 7, // The softness of the shadow
                      offset: Offset(0, 3), // The position of the shadow (x, y)
                    ),
                  ],
                ),
                child: Text(tile),
              ),
            ),
        ],
        onReorder: (oldIndex, newIndex) => updateMyTiles(oldIndex, newIndex),
      ),
    );
  }
}
