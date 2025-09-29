import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(),
      appBar: AppBar(
        centerTitle: true,
        title: Text("List And Card"),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          ListTile(
            leading: CircleAvatar(child: Text("1")),
            title: Text("Title"),
            subtitle: Text("Subtitle"),
            trailing: Icon(Icons.delete),
          ),
          Divider(height: 1, thickness: 1, color: Colors.black),
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.greenAccent,
                child: Text("2"),
              ),
              title: Text("CardTitle", style: TextStyle(color: Colors.blue)),
              subtitle: Text(
                "CardSubtitle",
                style: TextStyle(color: Colors.red),
              ),
              trailing: Icon(Icons.delete),
              iconColor: Colors.red,
            ),
          ),
          Divider(height: 0.5, thickness: 1, color: Colors.black),
          Card(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    "https://whc.unesco.org/uploads/thumbs/news_2251-384-216-20210218101259.jpg",
                  ),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.all(Radius.circular(10)),
                boxShadow: List.generate(
                  5,
                  (index) => BoxShadow(
                    color: Colors.black26,
                    blurRadius: 5,
                    offset: Offset(3, 7),
                  ),
                ),
              ),
              height: 100,
              child: ListTile(
                //horizontal top to buttom, vertical right, left to center
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_dRhE00KzS6y6iF3CDKC_JPLH-5cRRpfbYQ&s",
                  ),
                  child: Text(
                    "3",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                title: Text("ImageCard", style: TextStyle(fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 154, 14, 4)),),
                subtitle: Text("Subtitle", style: TextStyle(fontWeight: FontWeight.bold,color: Colors.red),),
                trailing: Icon(Icons.delete),
                iconColor: Colors.red,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
