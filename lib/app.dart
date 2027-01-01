
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'features/auth/presentation/screens/auth_gate.dart';


class DailyCalApp extends StatelessWidget {
  const DailyCalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DailyCal AI',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF16A36A)),
        scaffoldBackgroundColor: Color(0xFFF7F9F7),
      ),
      home: AuthGate(),
    );
  }
}
