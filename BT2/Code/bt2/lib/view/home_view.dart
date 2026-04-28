import 'package:bt2/controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'login_view.dart';

class HomeView extends StatelessWidget {
  final String userEmail;

  HomeView({required this.userEmail});

  final controller = AuthController();

  void logout(BuildContext context) async {
    await controller.logout();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => LoginView()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome: $userEmail"),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => logout(context),
              child: Text("Logout"),
            )
          ],
        ),
      ),
    );
  }
}