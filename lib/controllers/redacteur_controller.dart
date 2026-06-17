import 'package:cloud_firestore/cloud_firestore.dart';

class RedacteurController {
  // Instance Firestore — toutes les opérations passent par cette classe
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Stream temps-réel sur la collection redacteurs
  Stream<QuerySnapshot> get redacteursStream =>
      _firestore.collection('redacteurs').snapshots();

  /// CREATE — Ajoute un nouveau rédacteur dans Firestore
  Future<void> ajouterRedacteur(String nom, String specialite) async {
    try {
      await _firestore.collection('redacteurs').add({
        'nom': nom,
        'specialite': specialite,
      });
    } catch (e) {
      throw Exception('Erreur lors de l\'ajout : $e');
    }
  }

  /// UPDATE — Met à jour les champs d'un rédacteur existant
  Future<void> modifierRedacteur(
      String id, String nom, String specialite) async {
    try {
      await _firestore.collection('redacteurs').doc(id).update({
        'nom': nom,
        'specialite': specialite,
      });
    } catch (e) {
      throw Exception('Erreur lors de la modification : $e');
    }
  }

  /// DELETE — Supprime un rédacteur par son identifiant
  Future<void> supprimerRedacteur(String id) async {
    try {
      await _firestore.collection('redacteurs').doc(id).delete();
    } catch (e) {
      throw Exception('Erreur lors de la suppression : $e');
    }
  }
}
