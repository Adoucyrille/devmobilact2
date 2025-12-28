import 'dart:io';
import 'package:flutter_riverpod/legacy.dart';
import '../modele/endroit.dart';

class endroits_utilisateurs extends StateNotifier<List<Endroit>> {
  endroits_utilisateurs() : super(const []);

  void ajoutendroit(String nom, File? image) {
    final nouvelEndroit = Endroit(
      nom: nom,
      image: image,
    );

    state = [nouvelEndroit, ...state];
  }
}

// Création du provider Riverpod
final endroitsprovider =
    StateNotifierProvider<endroits_utilisateurs, List<Endroit>>(
  (ref) => endroits_utilisateurs(),
);
