import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';

class AjoutRedacteurPage extends StatefulWidget {
  // Contrôleur reçu par injection de dépendance
  final RedacteurController controller;

  const AjoutRedacteurPage({super.key, required this.controller});

  @override
  State<AjoutRedacteurPage> createState() => _AjoutRedacteurPageState();
}

class _AjoutRedacteurPageState extends State<AjoutRedacteurPage> {
  // Clé globale pour le formulaire
  final _formKey = GlobalKey<FormState>();

  // Contrôleurs pour les champs de texte
  final _nomController = TextEditingController();
  final _specialiteController = TextEditingController();

  // Indicateur de chargement pendant l'ajout
  bool _isLoading = false;

  // Style du bouton d'ajout
  final ButtonStyle stylebouton = ElevatedButton.styleFrom(
    backgroundColor: Colors.pink,
    foregroundColor: Colors.white,
    minimumSize: const Size(double.infinity, 50),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
  );

  @override
  void dispose() {
    // Libérer les contrôleurs pour éviter les fuites mémoire
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  /// Ajoute le rédacteur via le contrôleur
  Future<void> _ajouterRedacteur() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      await widget.controller.ajouterRedacteur(
        _nomController.text.trim(),
        _specialiteController.text.trim(),
      );
      if (mounted) _afficherSuccesDialog();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur : $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  /// Affiche une boîte de dialogue de succès
  void _afficherSuccesDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Succès'),
        content: const Text('Rédacteur ajouté avec succès !'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // ferme le dialog
              Navigator.pop(context); // retourne à la page précédente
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
        title: const Text('Ajouter un Rédacteur'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Champ Nom
              TextFormField(
                controller: _nomController,
                decoration: InputDecoration(
                  labelText: 'Nom',
                  prefixIcon: const Icon(Icons.person_outline, color: Colors.pink),
                  border: const OutlineInputBorder(),
                  focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.pink),
                  ),
                  labelStyle: const TextStyle(color: Colors.pink),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez entrer le nom du rédacteur';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Champ Spécialité
              TextFormField(
                controller: _specialiteController,
                decoration: InputDecoration(
                  labelText: 'Spécialité',
                  prefixIcon: const Icon(Icons.work_outline, color: Colors.pink),
                  border: const OutlineInputBorder(),
                  focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.pink),
                  ),
                  labelStyle: const TextStyle(color: Colors.pink),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez entrer la spécialité';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),

              // Bouton d'ajout
              _isLoading
                  ? const Center(child: CircularProgressIndicator(color: Colors.pink))
                  : ElevatedButton(
                      style: stylebouton,
                      onPressed: _ajouterRedacteur,
                      child: const Text(
                        'Ajouter le rédacteur',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
