import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/endroit.dart';

/// Gère l'état global de la liste des endroits favoris avec Riverpod v2.
class EndroitsNotifier extends Notifier<List<Endroit>> {
  @override
  List<Endroit> build() {
    // État initial : aucune entrée en mémoire au démarrage.
    return [];
  }

  /// Ajoute un nouvel endroit en tête de liste.
  void ajouterEndroit({
    required String nom,
    required File image,
    double? latitude,
    double? longitude,
    String? adresse,
  }) {
    final nouvelEndroit = Endroit(
      nom: nom,
      image: image,
      latitude: latitude,
      longitude: longitude,
      adresse: adresse,
    );

    state = [nouvelEndroit, ...state];
  }

  /// Supprime un endroit à partir de son identifiant unique.
  void supprimerEndroit(String id) {
    state = state.where((endroit) => endroit.id != id).toList();
  }
}

/// Provider global exposé à l'application.
final endroitsProvider =
    NotifierProvider<EndroitsNotifier, List<Endroit>>(EndroitsNotifier.new);
