import 'package:flutter/material.dart';

class LotsmoreproductsPage extends StatelessWidget {
  const LotsmoreproductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(207, 176, 39, 123),
        title: Text(
          "Lots More Products",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: const Color.fromARGB(255, 10, 9, 15),
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.only(left: 50, right: 50),
        children: [
          Card(
            child: ListTile(
              leading: Icon(Icons.phonelink_setup_outlined),
              title: Text(
                "TASK 1",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              subtitle: Text("Iphone,Samsung,Tecno"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.iron_rounded),
              title: Text(
                "Task 2",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("Iron,Heater,Electric kettle"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.health_and_safety),
              title: Text(
                "Task 3",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("Skin Care Products,Body sure,Makeup products "),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.watch_later_outlined),
              title: Text(
                "Task 4",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("Caps,Watch,Shoes"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.agriculture_rounded),
              title: Text(
                "task 4",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(""),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ),
        ],
      ),
    );
  }
}
