import 'package:flutter/material.dart';

class SectionIcone extends StatelessWidget {
  const SectionIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildIconeAction(
            context,
            icone: Icons.phone,
            etiquette: 'TEL',
            onTap: () {},
          ),
          _buildIconeAction(
            context,
            icone: Icons.mail_outline,
            etiquette: 'MAIL',
            onTap: () {},
          ),
          _buildIconeAction(
            context,
            icone: Icons.share,
            etiquette: 'PARTAGE',
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildIconeAction(
    BuildContext context, {
    required IconData icone,
    required String etiquette,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: Colors.pink.shade50,
            child: Icon(icone, color: Colors.pink, size: 24),
          ),
          const SizedBox(height: 6),
          Text(
            etiquette,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
