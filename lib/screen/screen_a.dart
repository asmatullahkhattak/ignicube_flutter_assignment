import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../res/style.dart';

class ScreenA extends StatelessWidget {
  const ScreenA({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Screen A', style: TextStyle(color: AppColor.white, fontSize: 24, fontWeight: FontWeight.bold),),
        backgroundColor: AppColor.blue,
        centerTitle: true,
      ),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColor.blue,
            foregroundColor: Colors.blue,
            textStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          onPressed: () {
            context.go('/screenB');
          },
          child: const Text('Go to Screen B', style: TextStyle(color: Colors.white),),
        ),
      ),
    );
  }
}