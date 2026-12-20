import 'dart:io';
import 'package:uuid/uuid.dart';

/// Instance globale utilisée pour générer des identifiants uniques (UUID v4).
const uuid = Uuid();

/// Modèle représentant un endroit favori enregistré par l'utilisateur.
class Endroit {
  Endroit({
    required this.nom,
    required this.image,
    this.latitude,
    this.longitude,
    this.adresse,
    String? id,
  }) : id = id ?? uuid.v4();

  final String id;
  final String nom;
  final File image;
  final double? latitude;
  final double? longitude;
  final String? adresse;

  /// Indique si des coordonnées GPS complètes sont disponibles pour afficher la carte.
  bool get aLocalisation => latitude != null && longitude != null;
}
