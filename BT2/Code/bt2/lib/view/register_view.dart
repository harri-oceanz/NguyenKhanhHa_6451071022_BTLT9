import 'package:bt2/controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'home_view.dart';

class RegisterView extends StatefulWidget {
  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final controller = AuthController();

  final email = TextEditingController();
  final password = TextEditingController();

  void register() async {
    await controller.register(email.text, password.text);

    if (controller.user != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomeView(userEmail: controller.user!.email!),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(controller: email),
          TextField(controller: password, obscureText: true),
          ElevatedButton(
            onPressed: register,
            child: Text("Register"),
          ),
        ],
      ),
    );
  }
}