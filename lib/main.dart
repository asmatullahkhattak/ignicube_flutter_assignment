import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ignicube_flutter_assignment/screen/screen_a.dart';
import 'package:ignicube_flutter_assignment/screen/screen_b.dart';
import 'package:ignicube_flutter_assignment/screen/screen_c.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const ScreenA(),
        ),
        GoRoute(
          path: '/screenB',
          builder: (context, state) => const ScreenB(),
        ),
        GoRoute(
          path: '/screenC',
          builder: (context, state) => ScreenC(),
        ),
      ],
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      title: 'Hashtag Highlighter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
    );
  }
}