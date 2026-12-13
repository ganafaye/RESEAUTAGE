import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'base_donnees.dart';

/// Provider global qui expose l'unique instance de la base de données.
/// Il ferme proprement la connexion quand l'app se termine.
final baseDonneesProvider = Provider<BaseDonnees>((ref) {
  final base = BaseDonnees();
  ref.onDispose(base.close);
  return base;
});