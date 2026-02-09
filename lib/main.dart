import 'package:flutter/material.dart';
import 'package:preco_bitcoin_app/home.dart';
import 'package:preco_bitcoin_app/router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig:
          router, //configura o roteamento usando o router definido em router.dart
      debugShowCheckedModeBanner: false,
    );
  }
}
