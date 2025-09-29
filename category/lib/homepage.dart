// home_page.dart

import 'package:category/basket.dart';
import 'package:category/menu_detail.dart';
import 'package:flutter/material.dart';
import 'package:category/data.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<bool> _isFavorited = List.filled(menu.length, false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Drawer(),
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Category",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MyBasket()),
              );
            },
            icon: const Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search, size: 35),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: "Search here...",
                ),
              ),
              const SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: menu.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                ),
                itemBuilder: (context, index) {
                  final item = menu[index];
                  return GestureDetector(
                    onTap: () async {
                      final newFavoriteStatus = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MenuDetail(
                            menus: MenuResponse(
                              names: item['name']!,
                              images: item['image']!,
                              prices: item['price']!,
                              dess: item['des']!,
                            ),
                            isFavorited: _isFavorited[index],
                          ),
                        ),
                      );

                      if (newFavoriteStatus != null) {
                        setState(() {
                          _isFavorited[index] = newFavoriteStatus as bool;
                        });
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Stack(
                        children: [
                          SizedBox(
                            height: 300,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                image: DecorationImage(
                                  image: AssetImage(item['image']!),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            left: 5,
                            bottom: 5,
                            child: Text(
                              item['name']!,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Positioned(
                            right: 5,
                            top: 5,
                            child: IconButton(
                              onPressed: () {
                                setState(() {
                                  _isFavorited[index] = !_isFavorited[index];
                                });
                              },
                              tooltip: 'Toggle Color',
                              icon: Icon(
                                Icons.favorite,
                                color: _isFavorited[index]
                                    ? Colors.red
                                    : Colors.grey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
