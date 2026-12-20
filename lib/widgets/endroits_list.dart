import 'package:flutter/material.dart';
import '../models/endroit.dart';
import '../vue/endroit_detail.dart';

/// Affiche la liste des endroits favoris ou un message si elle est vide.
class EndroitsList extends StatelessWidget {
  const EndroitsList({
    super.key,
    required this.endroits,
  });

  final List<Endroit> endroits;

  @override
  Widget build(BuildContext context) {
    if (endroits.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.location_on_outlined,
              size: 56,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 12),
            const Text('Aucun endroit favori pour le moment.'),
            const SizedBox(height: 4),
            Text(
              'Appuyez sur + pour en ajouter un.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: endroits.length,
      itemBuilder: (context, index) {
        final endroit = endroits[index];
        return ListTile(
          leading: CircleAvatar(
            radius: 26,
            backgroundImage: FileImage(endroit.image),
          ),
          title: Text(endroit.nom),
          subtitle: endroit.adresse != null ? Text(endroit.adresse!) : null,
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => EndroitDetail(endroit: endroit),
              ),
            );
          },
        );
      },
    );
  }
}
