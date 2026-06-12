import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'auth_services.dart';
import 'dashboard.dart';
import 'login.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthServices authServices = AuthServices();

    return StreamBuilder<User?>(
      stream: authServices.authStateChanges,
      builder: (context, snapshot) {
        // If the snapshot has user data, they are logged in!
        if (snapshot.hasData) {
          return const KTKASUWALINK();
        }
        // Otherwise, they are signed out, show the login page.
        return const Login();
      },
    );
  }
}
