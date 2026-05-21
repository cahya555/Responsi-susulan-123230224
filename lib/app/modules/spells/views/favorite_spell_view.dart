import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../widgets/empty_state.dart';

class FavoriteSpellView extends StatelessWidget {
  const FavoriteSpellView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    Box box = Hive.box(
      'favorite_spells',
    );

    return Scaffold(
      backgroundColor: const Color(0xff1e1e2c),
      appBar: AppBar(
        title: const Text(
          'Favorite Spells',
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (_, Box box, __) {
          if (box.values.isEmpty) {
            return const EmptyState(
              title: 'No Favorite Spell',
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: box.values.length,
            itemBuilder: (_, index) {
              final spell = box.getAt(index);

              return Container(
                margin: const EdgeInsets.only(
                  bottom: 16,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xff2d1b69),
                      Color(0xff1e1e2c),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(
                    24,
                  ),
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
                  contentPadding: const EdgeInsets.all(
                    18,
                  ),
                  title: Text(
                    spell['spell'],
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
                      spell['use'],
                      style: const TextStyle(
                        color: Colors.white70,
                        height: 1.5,
                      ),
                    ),
                  ),
                  trailing: Container(
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(
                        0.15,
                      ),
                      borderRadius: BorderRadius.circular(
                        14,
                      ),
                    ),
                    child: IconButton(
                      onPressed: () {
                        box.deleteAt(
                          index,
                        );

                        Get.snackbar(
                          'Deleted',
                          'Favorite Removed',
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                        );
                      },
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.redAccent,
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
