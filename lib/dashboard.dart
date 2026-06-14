import 'package:flutter/material.dart';
import 'package:flutter_application_1/mensfashion_page.dart';
import 'homeappliances_page.dart';
import 'phones_page.dart';
import 'healthandbeauty_page.dart';
import 'lotsmoreproducts_page.dart';
import 'profilepage.dart';
import 'auth_services.dart';
import 'login.dart';

class KTKASUWALINK extends StatelessWidget {
  const KTKASUWALINK({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- 1. CLEAN APPBAR WITH LOGOUT ENGINE ---
      appBar: AppBar(
        backgroundColor: Color.fromARGB(207, 176, 39, 123),
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: Color.fromRGBO(176, 39, 123, 0.2),
              backgroundImage: AssetImage('assets/ktlogo.jfif'),
            ),
            Text(
              "KASUWA LINK",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 10, 9, 15),
              ),
            ),
          ],
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              showDialog(
                context: context,
                builder: (BuildContext dialogContext) {
                  return AlertDialog(
                    title: const Text('Logout'),
                    content: const Text(
                      'Are you sure you want to log out of KT KASUWA LINK?',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                      TextButton(
                        onPressed: () async {
                          Navigator.pop(dialogContext);
                          try {
                            final Authservices authServices = Authservices();
                            await authServices.signOut();
                            if (context.mounted) {
                              Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                  builder: (context) => const Login(),
                                ),
                                (Route<dynamic> route) => false,
                              );
                            }
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Logout failed: $e')),
                              );
                            }
                          }
                        },
                        child: const Text(
                          'Logout',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),

      // --- 2. MAIN SCROLLABLE DASHBOARD BODY ---
      body: ListView(
        padding: const EdgeInsets.only(left: 50, right: 50, top: 20),
        children: [
          // --- FIXED WELCOME PROFILE LINK ROW ---
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 25),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                // Directly sets explicit opacities to stop withOpacity tracking errors
                color: const Color.fromRGBO(176, 39, 123, 0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: const Color.fromRGBO(176, 39, 123, 0.3),
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: const Color.fromRGBO(176, 39, 123, 0.2),
                    child: const Icon(Icons.person, size: 35),
                  ),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start, // Fixed dual cross typo
                    children: [
                      const Text(
                        "Welcome back!",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        "Tap here to manage your profile",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.grey,
                  ),
                ],
              ),
            ),
          ),

          // --- CATEGORY CARD 1: PHONES AND TABLETS ---
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PhonesPage()),
              );
            },
            child: const Card(
              child: ListTile(
                leading: Icon(Icons.phonelink_setup_outlined),
                title: Text(
                  "Phones and Tablets",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Iphone, Samsung, Tecno"),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // --- CATEGORY CARD 2: HOME APPLIANCES ---
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HomeappliancesPage(),
                ),
              );
            },
            child: const Card(
              child: ListTile(
                leading: Icon(Icons.iron_rounded),
                title: Text(
                  "Home Appliances",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Iron, Heater, Electric kettle"),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // --- CATEGORY CARD 3: HEALTH AND BEAUTY ---
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HealthandbeautyPage(),
                ),
              );
            },
            child: const Card(
              child: ListTile(
                leading: Icon(Icons.health_and_safety),
                title: Text(
                  "Health and Beauty",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  "Skin Care Products, Body sure, Makeup products",
                ),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // --- CATEGORY CARD 4: MEN'S FASHION ---
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MensfashionPage(),
                ),
              );
            },
            child: const Card(
              child: ListTile(
                leading: Icon(Icons.watch_later_outlined),
                title: Text(
                  "Men's Fashion",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Caps, Watch, Shoes"),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // --- CATEGORY CARD 5: LOTS MORE PRODUCTS ---
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LotsmoreproductsPage(),
                ),
              );
            },
            child: const Card(
              child: ListTile(
                leading: Icon(Icons.agriculture_rounded),
                title: Text(
                  "Lots More Products",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Agro Products and more"),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // --- CATEGORY CARD 6: CLOTHES, DAILY NEEDS, FARM FOODS ---
          GestureDetector(
            onTap: () {
              // Add custom page routing links here when created
            },
            child: const Card(
              child: ListTile(
                leading: Icon(Icons.shopping_bag_outlined),
                title: Text(
                  "Clothes, Daily Needs, Farm foods",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Clothes, Daily Needs, Farm foods"),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
