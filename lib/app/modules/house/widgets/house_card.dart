import 'package:flutter/material.dart';

import '../models/house_model.dart';

class HouseCard extends StatelessWidget {
  final HouseModel house;
  final bool isSelected;
  final VoidCallback onTap;

  const HouseCard({
    super.key,
    required this.house,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: 300,
        ),
        margin: const EdgeInsets.only(
          bottom: 16,
        ),
        padding: const EdgeInsets.all(
          18,
        ),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Colors.white10,
              Colors.white12,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected ? Colors.redAccent : Colors.white12,
            width: 2,
          ),
      
        ),
        child: Row(
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: Colors.white12,
                borderRadius: BorderRadius.circular(
                  20,
                ),
              ),
              child: Center(
                child: Text(
                  house.emoji ?? '🏰',
                  style: const TextStyle(
                    fontSize: 36,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          house.house ?? '',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Icon(
                        isSelected ? Icons.favorite : Icons.favorite_border,
                        color: isSelected ? Colors.redAccent : Colors.white54,
                        size: 28,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Founder',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    house.founder ?? '-',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
