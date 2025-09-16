// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter_application_wallet/bottom_navi.dart';
import 'package:flutter_application_wallet/home_page.dart';
import 'package:flutter_application_wallet/welcome_page.dart';

void main() {
  runApp(const WalletApp());
}

class WalletApp extends StatelessWidget {
  const WalletApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const WelcomePage(),
    );
  }
}
