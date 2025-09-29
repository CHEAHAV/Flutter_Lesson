import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Text("Account"),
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
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSro7KnIe2RKFUJsEDHrajn8iHBl4ZiIpvitA&s",
              ),
            ),
          ),
        ),
      ],
    );
  }
}
