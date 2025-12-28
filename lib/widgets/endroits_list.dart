import 'package:flutter/material.dart';
import '../modele/endroit.dart';
import '../vue/endroit_detail.dart';

class endroits_list extends StatelessWidget {
  const endroits_list({
    super.key,
    required this.endroits,
  });

  final List<Endroit> endroits;

  @override
  Widget build(BuildContext context) {
    if (endroits.isEmpty) {
      return const Center(
        child: Text("Aucun endroit favori pour le moment"),
      );
    }

    return ListView.builder(
      itemCount: endroits.length,
      itemBuilder: (context, index) {
        final endroit = endroits[index];

        return ListTile(
          title: Text(endroit.nom),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => endroit_detail(endroit: endroit),
              ),
            );
          },
        );
      },
    );
  }
}
