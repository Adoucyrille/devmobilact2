import 'package:flutter/material.dart';
import '../modele/endroit.dart';

class endroit_detail extends StatelessWidget {
  const endroit_detail({
    super.key,
    required this.endroit,
  });

  final Endroit endroit;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(endroit.nom),
      ),
      body: Center(
        child: Text(
          endroit.nom,
          style: const TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
