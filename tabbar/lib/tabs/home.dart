import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Text("HomePage"),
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
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS357Zd0UtvtK0KHlW2Bw_ULh1D0j2jX2HBAQ&s",
              ),
            ),
          ),
        ),
      ],
    );
  }
}
