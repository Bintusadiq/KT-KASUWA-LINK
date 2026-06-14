import 'package:flutter/material.dart';
import 'forget_passwordsent.dart';
import 'auth_services.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  String email = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Forget Password")),
      body: Column(
        children: [
          Text("Use the form below to request for password reset"),
          SizedBox(height: 20),
          Text("Email"),
          TextFormField(
            onChanged: (value) {
              email = value;
            },
          ),
          SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              debugPrint(email);
              authservices.value.resetPassword(username: email);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ForgetPasswordSent()),
              );
            },
            child: Text("Submit"),
          ),
        ],
      ),
    );
  }
}
