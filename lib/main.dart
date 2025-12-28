import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'vue/endroitsinterface.dart';

void main() {
  runApp(
    const ProviderScope(
      child: monApplication(),
    ),
  );
}

class monApplication extends StatelessWidget {
  const monApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestion des endroits préférés',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const endroitsinterface(),
    );
  }
}
