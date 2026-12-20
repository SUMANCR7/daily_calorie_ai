
import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../bindings/auth_bindings.dart';
import '../controllers/auth_controller.dart';
import 'login_screen.dart';
import '../../../home/presentation/main_navigation_screen.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  late final AuthController authController;

  @override
  void initState() {
    super.initState();

    AuthBinding().dependencies();
    authController = Get.find<AuthController>();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: authController.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasError) {
          return const Scaffold(
            body: Center(
              child: Text('Unable to check login status.'),
            ),
          );
        }

        if (snapshot.data != null) {
          return const MainNavigationScreen();
        }

        return const LoginScreen();
      },
    );
  }
}
