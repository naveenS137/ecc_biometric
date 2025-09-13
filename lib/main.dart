import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:cryptography/cryptography.dart';

import 'initial_page.dart';
import 'login_page.dart';
import 'register_page.dart';
import 'welcome_page.dart';

// Mock Server
class MockServer {
  final Map<String, Map<String, dynamic>> _users = {};
  int _nextUserId = 1;

  Future<Map<String, dynamic>> register(String name, String publicKey) async {
    final userId = _nextUserId.toString().padLeft(3, '0');
    _users[userId] = {'name': name, 'publicKey': publicKey};
    _nextUserId++;
    return {'userId': userId};
  }

  Future<Map<String, dynamic>> getChallenge(String userId, String name) async {
    if (_users.containsKey(userId) && _users[userId]!['name'] == name) {
      final challenge =
          List.generate(6, (_) => Random().nextInt(10)).join();
      return {'challenge': challenge, 'name': name};
    } else {
      throw Exception('User not found');
    }
  }

  Future<Map<String, dynamic>> login(
      String userId, String name, String signature, String challenge) async {
    if (_users.containsKey(userId) && _users[userId]!['name'] == name) {
      final publicKeyBytes = base64Decode(_users[userId]!['publicKey']);
      final publicKey = SimplePublicKey(publicKeyBytes, type: KeyPairType.ed25519);

      final isValid = await Ed25519().verify(
        utf8.encode(challenge),
        signature: Signature(base64Decode(signature), publicKey: publicKey),
      );

      if (isValid) {
        return {'message': 'Login Successful'};
      } else {
        throw Exception('Invalid signature');
      }
    } else {
      throw Exception('User not found');
    }
  }
}


void main() {
  runApp(
    Provider(
      create: (_) => MockServer(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'ECC Biometric Auth',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      routerConfig: _router,
    );
  }
}

final _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const InitialPage(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterPage(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/welcome/:name',
      builder: (context, state) {
        final name = state.pathParameters['name']!;
        return WelcomePage(name: name);
      },
    ),
  ],
);
