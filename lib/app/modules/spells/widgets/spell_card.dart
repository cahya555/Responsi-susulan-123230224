import 'package:flutter/material.dart';

import '../models/spell_model.dart';

class SpellCard extends StatelessWidget {
  final SpellModel spell;
  final bool isFavorite;
  final VoidCallback onFavorite;

  const SpellCard({
    super.key,
    required this.spell,
    required this.isFavorite,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xff2d1b69),
            Color(0xff1e1e2c),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(
              0.2,
            ),
            blurRadius: 10,
            offset: const Offset(
              0,
              5,
            ),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(18),
        title: Text(
          spell.spell ?? '',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(
            top: 8,
          ),
          child: Text(
            spell.use ?? '',
            style: const TextStyle(
              color: Colors.white70,
              height: 1.5,
            ),
          ),
        ),
        trailing: Container(
          decoration: BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(
              14,
            ),
          ),
          child: IconButton(
            onPressed: onFavorite,
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.redAccent,
            ),
          ),
        ),
      ),
    );
  }
}
