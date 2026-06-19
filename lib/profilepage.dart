import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/login.dart';
import 'package:flutter_application_1/auth_services.dart';
import 'username_page.dart'; // 🌟 Clean import of your new standalone name setup screen

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String selectedRole = "Buyer";
  bool isLoading = false;
  String currentUsername = "No Name Set";

  @override
  void initState() {
    super.initState();
    final user = FirebaseAuth.instance.currentUser;
    setState(() {
      currentUsername =
          (user?.displayName == null || user!.displayName!.isEmpty)
          ? "No Name Set"
          : user.displayName!;
    });
  }

  // 🌟 Your exact customer state save action from your previous code
  void saveAccountState() async {
    setState(() {
      isLoading = true;
    });

    try {
      // Keeps your exact original buyer/seller storage behavior completely intact
      print("SAVING USER STATE TO DATABASE: Status is set to -> $selectedRole");

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Account role updated to $selectedRole!"),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error saving role: $e"),
            backgroundColor: const Color.fromARGB(255, 160, 25, 15),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  void _openDeleteAccountPopup(BuildContext parentContext) {
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();

    showDialog(
      context: parentContext,
      builder: (dialogContext) => AlertDialog(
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
            onPressed: () => Navigator.pop(dialogContext),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 184, 26, 14),
            ),
            child: const Text(
              "Permanently Delete",
              style: TextStyle(color: Color.fromARGB(255, 177, 36, 26)),
            ),
            onPressed: () async {
              try {
                await Authservices().deleteAccount(
                  email: emailController.text.trim(),
                  password: passwordController.text.trim(),
                );
                if (parentContext.mounted) {
                  Navigator.pop(dialogContext);
                  Navigator.pushReplacementNamed(parentContext, '/login');
                }
              } catch (e) {
                if (dialogContext.mounted) {
                  ScaffoldMessenger.of(dialogContext).showSnackBar(
                    SnackBar(content: Text("Deletion failed: $e")),
                  );
                }
              }
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const brandColor = Color.fromARGB(207, 176, 39, 123);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: brandColor,
        centerTitle: true,
        title: const Text("Profile", style: TextStyle(color: Colors.white)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const SizedBox(height: 20),

                // --- PROFILE AVATAR ---
                CircleAvatar(
                  radius: 45,
                  backgroundColor: const Color.fromARGB(51, 176, 39, 123),
                  child: const Icon(Icons.person, size: 45, color: brandColor),
                ),
                const SizedBox(height: 10),

                // 🌟 THE UNEDITED NAME DISPLAY RIGHT UNDER THE AVATAR
                Text(
                  currentUsername,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 25),

                // 🌟 INTERACTIVE TAP-TO-EDIT USERNAME CARD WITH TEXT "USERNAME"
                GestureDetector(
                  onTap: () async {
                    // Opens your new UsernamePage and listens for the saved result
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            UsernamePage(currentName: currentUsername),
                      ),
                    );

                    // If a valid string is passed back from popping the page, refresh the layout instantly
                    if (result != null && result is String) {
                      setState(() {
                        currentUsername = result;
                      });
                    }
                  },
                  child: Card(
                    elevation: 1.5,
                    color: Colors.white,
                    child: ListTile(
                      leading: const Icon(
                        Icons.badge_outlined,
                        color: Colors.grey,
                      ),
                      title: const Text(
                        "Username", // Text label "username" as specified
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      subtitle: Text(
                        currentUsername,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      trailing: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "Edit",
                            style: TextStyle(
                              color: brandColor,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 14,
                            color: brandColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // --- INTERACTIVE BUYER CARD ---
                GestureDetector(
                  onTap: () {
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
                const SizedBox(height: 35),

                // 🌟 YOUR EXACT ACCOUNT ROLE STATE SAVE BUTTON
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: brandColor,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: isLoading ? null : () => saveAccountState(),
                  child: const Text(
                    "Save Status Changes",
                    style: TextStyle(
                      color: Color.fromARGB(242, 255, 255, 255),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 15),

                // --- LOGOUT BUTTON ---
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    elevation: 0,
                    minimumSize: const Size(double.infinity, 50),
                  ),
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
                                  await Authservices().signOut();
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
                                      SnackBar(
                                        content: Text('Logout failed: $e'),
                                      ),
                                    );
                                  }
                                }
                              },
                              child: const Text(
                                'Logout',
                                style: TextStyle(
                                  color: Color.fromARGB(255, 231, 28, 13),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: const Text(
                    "Logout",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // --- DELETE ACCOUNT BUTTON ---
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade50,
                    side: const BorderSide(color: Colors.red),
                    minimumSize: const Size(double.infinity, 50),
                    elevation: 0,
                  ),
                  onPressed: () => _openDeleteAccountPopup(context),
                  child: const Text(
                    "Delete Account",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
