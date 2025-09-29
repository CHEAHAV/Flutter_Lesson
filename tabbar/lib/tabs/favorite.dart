import 'package:flutter/material.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Text("Favorite"),
        Center(
          child: Container(
            width: 400,
            height: 400,
            decoration: BoxDecoration(
              border: BoxBorder.all(width: 2, color: Colors.red),
            ),
            child: Image(
              fit: BoxFit.cover,
              image: NetworkImage(
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQplCY9uIDw2VM9y8aSX8VXBwQqA240zH0ayw&s",
              ),
            ),
          ),
        ),
      ],
    );
  }
}
