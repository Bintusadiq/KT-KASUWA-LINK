import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/login.dart';
import 'package:flutter_application_1/auth_services.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // --- STATE VARIABLES & METHODS ---
  // Fixes the 'selectedRole' and 'isLoading' undefined errors
  String selectedRole = "Buyer";
  bool isLoading = false;

  // Placeholder for your save action (referenced in 531d04ba-045c-450f-add7-c481e97e72bd)
  void saveProfileRole() {
    setState(() {
      isLoading = true;
    });

    setState(() {
      isLoading = false;
    });
  }

  void _openDeleteAccountPopup(BuildContext context) {
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Your Account"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "For security, please re-enter your credentials to confirm deletion.",
            ),
            const SizedBox(height: 15),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Permanently Delete"),
            onPressed: () async {
              await Authservices().deleteAccount(
                email: emailController.text.trim(),
                password: passwordController.text.trim(),
              );
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const brandColor = Color.fromARGB(207, 176, 39, 123);

    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: brandColor,
        centerTitle: true,
        title: const Text("Profile", style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // --- YOUR PROFILE AVATAR ---
              // Fixes the parameter type double/int mismatch from 45583322-4acd-4e06-8b02-d4f68629d203
              CircleAvatar(
                radius: 50,
                backgroundColor: const Color.fromARGB(
                  51,
                  176,
                  39,
                  123,
                ), // 0.2 opacity converted to 51 (int)
                child: Icon(Icons.person, size: 50, color: brandColor),
              ),
              const SizedBox(height: 30),

              // --- LECTURER'S DATA DISPLAY CARDS ---
              Card(
                child: ListTile(
                  leading: const Icon(Icons.badge, color: Colors.grey),
                  title: const Text("Full Name:"),
                  subtitle: Text(user?.displayName ?? "Not Configured"),
                ),
              ),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.email, color: Colors.grey),
                  title: const Text("Email:"),
                  subtitle: Text(user?.email ?? "Not Configured"),
                ),
              ),
              const SizedBox(height: 20),

              // --- INTERACTIVE BUYER CARD ---
              GestureDetector(
                onTap: () {
                  // This works perfectly now because the widget is a StatefulWidget
                  setState(() {
                    selectedRole = "Buyer";
                  });
                },
                child: Card(
                  elevation: selectedRole == "Buyer" ? 4 : 1,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(
                      color: selectedRole == "Buyer"
                          ? brandColor
                          : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(
                          selectedRole == "Buyer"
                              ? Icons.radio_button_checked
                              : Icons.radio_button_off,
                          color: selectedRole == "Buyer"
                              ? brandColor
                              : Colors.grey,
                          size: 24,
                        ),
                        const SizedBox(width: 15),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Buyer",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "I want to discover and purchase marketplace items.",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // --- INTERACTIVE SELLER CARD ---
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedRole = "Seller";
                  });
                },
                child: Card(
                  elevation: selectedRole == "Seller" ? 4 : 1,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(
                      color: selectedRole == "Seller"
                          ? brandColor
                          : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(
                          selectedRole == "Seller"
                              ? Icons.radio_button_checked
                              : Icons.radio_button_off,
                          color: selectedRole == "Seller"
                              ? brandColor
                              : Colors.grey,
                          size: 24,
                        ),
                        const SizedBox(width: 15),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Seller",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "I want to list market items for sale.",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // --- SAVE PROFILE ACTION BUTTON ---
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: brandColor,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: isLoading ? null : () => saveProfileRole(),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Save Account Configuration",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
              ),
              const SizedBox(height: 15),

              // --- LECTURER'S LOGOUT BUTTON ---
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () async {
                  await FirebaseAuth.instance.signOut();
                  if (context.mounted) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const Login()),
                      (route) => false,
                    );
                  }
                },
                child: const Text(
                  "Logout",
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              // Ensure this is inside your main Column children list
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () {
                  _openDeleteAccountPopup(context);
                },
                child: const Text(
                  "Delete Account",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
