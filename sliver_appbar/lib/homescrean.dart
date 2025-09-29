import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 218, 207, 218),
      body: CustomScrollView(
        slivers: [
          //slver app bar
          SliverAppBar(
            centerTitle: true,
            backgroundColor: Colors.green,
            leading: Icon(Icons.menu),
            // title: Text("S L I V E R A P P B A R"),
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(color: Colors.blue),
              centerTitle: true,
              title: Text("S L I V E R A P P B A R"),
            ),
          ),

          //sliver item
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(25),
                child: Container(height: 400, color: Colors.amber),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(25),
                child: Container(height: 400, color: Colors.amber),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(25),
                child: Container(height: 400, color: Colors.amber),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(25),
                child: Container(height: 400, color: Colors.amber),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(25),
                child: Container(height: 400, color: Colors.amber),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
