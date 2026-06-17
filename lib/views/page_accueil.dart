import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';
import '../widgets/section_titre.dart';
import '../widgets/section_texte.dart';
import '../widgets/section_icone.dart';
import '../widgets/section_service.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';

class PageAccueil extends StatelessWidget {
  // Instanciation du contrôleur ici → injection vers les pages destination
  final RedacteurController controller = RedacteurController();

  PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ── AppBar ─────────────────────────────────────────────────
      appBar: AppBar(
        title: const Text(
          'Magazine Infos',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Rechercher',
            onPressed: () {},
          ),
        ],
      ),

      // ── Drawer ─────────────────────────────────────────────────
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // En-tête du drawer
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.pink),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: const [
                  Icon(Icons.menu_book, color: Colors.white, size: 36),
                  SizedBox(height: 8),
                  Text(
                    'Magazine Infos',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Élément 1 : Ajouter un Rédacteur
            ListTile(
              leading: const Icon(Icons.person_add, color: Colors.pink),
              title: const Text('Ajouter un Rédacteur'),
              onTap: () {
                Navigator.pop(context); // ferme le drawer
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        AjoutRedacteurPage(controller: controller),
                  ),
                );
              },
            ),

            const Divider(),

            // Élément 2 : Informations des Rédacteurs
            ListTile(
              leading: const Icon(Icons.people, color: Colors.pink),
              title: const Text('Informations des Rédacteurs'),
              onTap: () {
                Navigator.pop(context); // ferme le drawer
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        RedacteurInfoPage(controller: controller),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      // ── Corps ──────────────────────────────────────────────────
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image de couverture
            Image.network(
              'https://images.unsplash.com/photo-1504711434969-e33886168f5c?w=800',
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 200,
                color: Colors.pink.shade50,
                child: const Icon(Icons.image, size: 64, color: Colors.pink),
              ),
            ),

            // Sections de contenu
            const SectionTitre(),
            const SectionTexte(),
            const Divider(indent: 24, endIndent: 24, height: 24),
            const SectionIcone(),
            const Divider(indent: 24, endIndent: 24, height: 8),
            const SectionService(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
