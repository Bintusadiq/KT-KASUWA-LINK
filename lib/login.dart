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

          SizedBox(height: 20),
          Visibility(
            visible: incorrect,
            child: Text(
              "Incorrect Login Details",
              style: TextStyle(color: Color.fromARGB(234, 202, 21, 21)),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              debugPrint(email);
              debugPrint(password);
              try {
                authservices.value.signIn(
                  emailAdress: email,
                  userpassword: password,
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => KTKASUWALINK()),
                );
              } on FirebaseAuthException catch (e) {
                debugPrint(e.message);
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
