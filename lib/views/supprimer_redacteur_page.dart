import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';

class SupprimerRedacteurPage extends StatelessWidget {
  // Rédacteur à supprimer et contrôleur reçus par injection
  final Redacteur redacteur;
  final RedacteurController controller;

  const SupprimerRedacteurPage({
    super.key,
    required this.redacteur,
    required this.controller,
  });

  // Style personnalisé pour le bouton de suppression
  static final ButtonStyle _styleBoutonSupprimer = ElevatedButton.styleFrom(
    backgroundColor: Colors.red,
    foregroundColor: Colors.white,
    minimumSize: const Size(double.infinity, 50),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
  );

  static final ButtonStyle _styleBoutonAnnuler = OutlinedButton.styleFrom(
    minimumSize: const Size(double.infinity, 50),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
    side: const BorderSide(color: Colors.grey),
  );

  /// Supprime le rédacteur via le contrôleur et affiche la confirmation
  Future<void> _supprimerRedacteur(BuildContext context) async {
    try {
      await controller.supprimerRedacteur(redacteur.id);
      if (context.mounted) _afficherSuccesDialog(context);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur : $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  /// Boîte de dialogue confirmant la suppression réussie
  void _afficherSuccesDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Suppression réussie'),
        content: Text(
          'Le rédacteur "${redacteur.nom}" a été supprimé.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // ferme le dialog
              Navigator.pop(context); // retourne à la liste
            },
            child: const Text('OK', style: TextStyle(color: Colors.pink)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Supprimer le Rédacteur'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icône d'avertissement
            const Icon(
              Icons.warning_amber_rounded,
              size: 72,
              color: Colors.orange,
            ),
            const SizedBox(height: 24),

            // Message de confirmation
            Text(
              'Voulez-vous vraiment supprimer le rédacteur "${redacteur.nom}" ?',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),

            // Informations du rédacteur
            Text(
              'Spécialité : ${redacteur.specialite}',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 40),

            // Bouton Supprimer
            ElevatedButton.icon(
              style: _styleBoutonSupprimer,
              icon: const Icon(Icons.delete),
              label: const Text(
                'Supprimer le rédacteur',
                style: TextStyle(fontSize: 16),
              ),
              onPressed: () => _supprimerRedacteur(context),
            ),
            const SizedBox(height: 12),

            // Bouton Annuler
            OutlinedButton(
              style: _styleBoutonAnnuler,
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Annuler',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
