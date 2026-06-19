import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'auth_services.dart';
import 'dashboard.dart';
import 'register.dart';
import 'forget_password.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  String _errorMessage = "";
  String email = "";

  String password = "";

  bool incorrect = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("login page")),
      body: Column(
        children: [
          Image.asset('assets/ktlogo.jfif'),
          Text("Welcome to KT KASUWA LINK,Login to continue"),
          SizedBox(height: 20),
          Text("Email"),
          TextFormField(
            onChanged: (value) {
              email = value;
            },
          ),
          SizedBox(height: 10),
          Text("Password"),
          TextFormField(
            obscureText: true,
            onChanged: (value) {
              password = value;
            },
          ),
          if (_errorMessage.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                _errorMessage,
                style: const TextStyle(color: Colors.red),
              ),
            ),

          SizedBox(height: 20),

          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              setState(() {
                _errorMessage = "";
                incorrect = false;
              });
              debugPrint(email);
              debugPrint(password);
              try {
                await authservices.value.signIn(
                  emailAdress: email,
                  userpassword: password,
                );
                if (!context.mounted) return;
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => KTKASUWALINK()),
                );
              } on FirebaseAuthException catch (e) {
                setState(() {
                  _errorMessage = "Incorrect Login Details";
                });

                debugPrint("Firebase Error:${e.message}");
              } catch (e) {
                setState(() {
                  _errorMessage = "An unexpected error occured";
                });
                debugPrint("General error:$e");
              }
            },
            child: Text("Submit"),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (cotext) => ForgetPassword()),
              );
            },
            child: Text("Forget Password"),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (cotext) => Register()),
              );
            },
            child: Text("Sign Up"),
          ),
        ],
      ),
    );
  }
}
