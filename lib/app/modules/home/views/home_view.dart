import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../../../widgets/custom_appbar.dart';

class HomeView extends StatelessWidget {
  const HomeView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xff1e1e2c,
      ),
      appBar: const CustomAppBar(
        title: 'Harry Potter App',
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            const Text(
              'Welcome Wizard',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Choose your magic menu',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 18,
                mainAxisSpacing: 18,
                children: [
                  _buildMenuCard(
                    title: 'Spells',
                    icon: Icons.auto_fix_high,
                    color: Colors.deepPurple,
                    onTap: () {
                      Get.toNamed(
                        Routes.SPELL,
                      );
                    },
                  ),
                  _buildMenuCard(
                    title: 'Houses',
                    icon: Icons.home,
                    color: Colors.amber,
                    onTap: () {
                      Get.toNamed(
                        Routes.HOUSE,
                      );
                    },
                  ),
                  _buildMenuCard(
                    title: 'Profile',
                    icon: Icons.person,
                    color: Colors.teal,
                    onTap: () {
                      Get.toNamed(
                        Routes.PROFILE,
                      );
                    },
                  ),
                  _buildMenuCard(
                    title: 'Books',
                    icon: Icons.menu_book,
                    color: Colors.indigo,
                    onTap: () {
                      Get.toNamed(
                        Routes.BOOK,
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            colors: [
              color.withOpacity(0.9),
              color.withOpacity(0.6),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 60,
              color: Colors.white,
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
