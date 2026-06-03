import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(207, 176, 39, 123),
          title: Text(
            "KT KASUWA LINK",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: const Color.fromARGB(255, 10, 9, 15),
            ),
          ),
          centerTitle: true,
          leading: CircleAvatar(
            backgroundImage: AssetImage('assets/ktlogo.jfif'),
          ),
        ),
        body: ListView(
          padding: EdgeInsets.only(left: 50, right: 50),
          children: [
            Card(
              child: ListTile(
                leading: Icon(Icons.phonelink_setup_outlined),
                title: Text(
                  "Phones and tablets",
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
                  "Home appliances",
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
                  "Health and beauty",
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
                  "Mens passion",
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
                  "Lots More Products",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Clothes,Daily Needs,Farm foods"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
          ],
        ),
      ),
    ),
  ); //runApp
}
