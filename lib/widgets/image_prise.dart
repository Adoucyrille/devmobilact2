import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class image_prise extends StatefulWidget {
  const image_prise({
    super.key,
    required this.onphotoselectionne,
  });

  final void Function(File image) onphotoselectionne;

  @override
  State<image_prise> createState() => _image_priseState();
}

class _image_priseState extends State<image_prise> {
  File? _photoselectionne;

  Future<void> _prendrePhoto() async {
    final imagePicker = ImagePicker();
    final photoprise = await imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
    );

    if (photoprise == null) {
      return;
    }

    setState(() {
      _photoselectionne = File(photoprise.path);
    });

    widget.onphotoselectionne(_photoselectionne!);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 150,
          width: double.infinity,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
          ),
          child: _photoselectionne == null
              ? const Text("Aucune photo prise")
              : GestureDetector(
                  onTap: _prendrePhoto,
                  child: Image.file(
                    _photoselectionne!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
        ),
        const SizedBox(height: 10),
        TextButton.icon(
          onPressed: _prendrePhoto,
          icon: const Icon(Icons.camera),
          label: const Text("Prendre une photo"),
        ),
      ],
    );
  }
}
