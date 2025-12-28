import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/endroits_utilisateurs.dart';
import '../widgets/image_prise.dart';

class ajout_endroit extends ConsumerStatefulWidget {
  const ajout_endroit({super.key});

  @override
  ConsumerState<ajout_endroit> createState() => _ajout_endroitState();
}

class _ajout_endroitState extends ConsumerState<ajout_endroit> {
  final _nomController = TextEditingController();
  File? _imageSelectionnee;

  void _enregistreendroit() {
    final nomSaisi = _nomController.text;

    if (nomSaisi.isEmpty || _imageSelectionnee == null) {
      return;
    }

    ref
        .read(endroitsprovider.notifier)
        .ajoutendroit(nomSaisi, _imageSelectionnee);

    Navigator.of(context).pop();
  }

  void _imageChoisie(File image) {
    _imageSelectionnee = image;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text("Ajout d'un nouveau endroit", style: TextStyle(color: Colors.white),),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(
                labelText: "Nom de l'endroit",
              ),
            ),
            const SizedBox(height: 16),
            image_prise(onphotoselectionne: _imageChoisie),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _enregistreendroit,
              icon: const Icon(Icons.add),
              label: const Text("Ajouter un nouveau endroit"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange, // <-- couleur de fond
                foregroundColor: Colors.white,   // <-- couleur du texte et de l'icône
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                textStyle: const TextStyle(fontSize: 16), 
              ),
            )

          ],
        ),
      ),
    );
  }
}
