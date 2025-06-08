import 'package:devmoi/controller/auth.dart';
import 'package:devmoi/view/homeapp/homepage.dart';
import 'package:devmoi/view/homeapp/loginpage.dart';
import 'package:flutter/material.dart';

class Redirection extends StatefulWidget {
  const Redirection({super.key});

  @override
  State<Redirection> createState() => _RedirectionState();
}

class _RedirectionState extends State<Redirection> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: Auth().authStateChanges,
        builder: (context, Snapshot) {
          if (Snapshot.connectionState == ConnectionState.waiting) {
            return const CircularProgressIndicator();
          } else if (Snapshot.hasData) {
            return Homepage();
          } else {
            return Loginpage();
          }
        });
  }
}
