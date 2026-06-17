import 'package:flutter/material.dart';

class SectionService extends StatelessWidget {
  const SectionService({super.key});

  static const List<Map<String, String>> _rubriques = [
    {
      'titre': 'Culture',
      'url': 'https://images.unsplash.com/photo-1518998053901-5348d3961a04?w=400',
    },
    {
      'titre': 'Technologie',
      'url': 'https://images.unsplash.com/photo-1518770660439-4636190af475?w=400',
    },
    {
      'titre': 'Société',
      'url': 'https://images.unsplash.com/photo-1529156069898-49953e39b3ac?w=400',
    },
    {
      'titre': 'Science',
      'url': 'https://images.unsplash.com/photo-1532094349884-543559244c04?w=400',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _rubriques.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1.3,
        ),
        itemBuilder: (context, index) {
          final rubrique = _rubriques[index];
          return ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  rubrique['url']!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: Colors.pink.shade100,
                    child: const Icon(Icons.image, color: Colors.pink),
                  ),
                ),
                // Overlay dégradé pour lisibilité du texte
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.55),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 8,
                  left: 10,
                  child: Text(
                    rubrique['titre']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
