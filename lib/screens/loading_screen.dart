import 'dart:async';
import 'package:flutter/material.dart';
import 'package:saglikli_yasam/screens/main_screen.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const MainScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/loading.png", width: 160),
            const SizedBox(height: 20),
            const Text("Developed by Yusuf GÜVER...", style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
