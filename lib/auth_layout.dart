import 'package:flutter/material.dart';
import 'auth_services.dart';
import 'loadingpage.dart';
import 'dashboard.dart';
import 'login.dart';

class AuthLayout extends StatelessWidget {
  const AuthLayout({super.key, this.widgetIfNotConnected});

  final Widget? widgetIfNotConnected;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: authservices,
      builder: (context, authServices, child) {
        return StreamBuilder(
          stream: authServices.authStateChanges,
          builder: (context, snapshot) {
            Widget widget;
            if (snapshot.connectionState == ConnectionState.waiting) {
              widget = AppLoadingPage();
            } else if (snapshot.hasData) {
              widget = KTKASUWALINK();
            } else {
              widget = Login();
            }
            return widget;
          },
        );
      },
    );
  }
}
