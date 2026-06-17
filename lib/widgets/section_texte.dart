import 'package:flutter/material.dart';

class SectionTexte extends StatelessWidget {
  const SectionTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Text(
        'Magazine Infos est bien plus qu\'un simple magazine d\'informations. '
        'C\'est votre passerelle vers le monde, une source inestimable de '
        'connaissances et d\'actualités soigneusement sélectionnées pour vous '
        'éclairer sur les enjeux mondiaux, la culture, la science, et même '
        'le divertissement.',
        style: TextStyle(
          fontSize: 15,
          height: 1.7,
          color: Colors.grey.shade800,
        ),
        textAlign: TextAlign.justify,
      ),
    );
  }
}
