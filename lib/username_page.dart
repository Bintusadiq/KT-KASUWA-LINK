import 'package:flutter/material.dart';
import 'database_service.dart';

class UsernamePage extends StatefulWidget {
  final String currentName;

  const UsernamePage({super.key, required this.currentName});

  @override
  State<UsernamePage> createState() => _UsernamePageState();
}

class _UsernamePageState extends State<UsernamePage> {
  final TextEditingController nameController = TextEditingController();
  bool isLoading = false;

  final Color brandColor = const Color.fromARGB(207, 176, 39, 123);

  @override
  void initState() {
    super.initState();
    // Pre-populates if they have a name, otherwise leaves it empty for first-time use
    nameController.text = (widget.currentName == "No Name Set")
        ? ""
        : widget.currentName;
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  void saveUsername() async {
    String newUsername = nameController.text.trim();

    if (newUsername.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please type a name before saving."),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      await DatabaseService().create(
        path: 'users/profile/username',
        data: {'username': nameController.text.trim()},
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Username saved successfully!"),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error saving username: $e"),
            backgroundColor: Colors.red,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // 🌟 APP BAR: Crisp clean white with automatic dark back arrow and title text
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading:
            true, // Forces Flutter to build the back arrow automatically
        iconTheme: IconThemeData(
          color: Colors.grey.shade800,
        ), // Styles the back arrow to dark grey
        title: Text(
          "Username",
          style: TextStyle(
            color: Colors.grey.shade900,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Exact spacing of 10 under the AppBar
            const SizedBox(height: 10),

            // The Editable Entry Card
            Card(
              elevation: 2,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 6.0,
                ),
                child: TextField(
                  controller: nameController,
                  autofocus: true,
                  style: const TextStyle(color: Colors.black, fontSize: 16),
                  decoration: const InputDecoration(
                    icon: Icon(Icons.edit_note, color: Colors.grey),
                    labelText: "Your Name",
                    labelStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                    hintText: "Type your username here",
                  ),
                ),
              ),
            ),

            // Exact spacing of 20 under the Entry Card
            const SizedBox(height: 20),

            // Save Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: brandColor,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: isLoading ? null : saveUsername,
              child: isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Text(
                      "Save",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
