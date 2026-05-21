import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../models/character_model.dart';

class CharacterCard extends StatelessWidget {

  final CharacterModel character;
  final VoidCallback onTap;

  const CharacterCard({
    super.key,
    required this.character,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap: onTap,

      child: Container(

        decoration: BoxDecoration(

          gradient: const LinearGradient(

            colors: [
              Color(0xff2d1b69),
              Color(0xff1e1e2c),
            ],

            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),

          borderRadius:
              BorderRadius.circular(24),

          boxShadow: [

            BoxShadow(
              color: Colors.black.withOpacity(
                0.25,
              ),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),

        child: Padding(

          padding: const EdgeInsets.all(14),

          child: Row(

            children: [

              Hero(

                tag: character.fullName ?? '',

                child: ClipRRect(

                  borderRadius:
                      BorderRadius.circular(18),

                  child: CachedNetworkImage(

                    imageUrl:
                        character.image ?? '',

                    width: 90,
                    height: 90,

                    fit: BoxFit.cover,

                    placeholder:
                        (_, __) {

                      return Container(

                        width: 90,
                        height: 90,

                        decoration: BoxDecoration(

                          color: Colors.white12,

                          borderRadius:
                              BorderRadius.circular(
                            18,
                          ),
                        ),

                        child: const Center(

                          child:
                              CircularProgressIndicator(
                            color: Colors.amber,
                          ),
                        ),
                      );
                    },

                    errorWidget:
                        (_, __, ___) {

                      return Container(

                        width: 90,
                        height: 90,

                        decoration: BoxDecoration(

                          color: Colors.white12,

                          borderRadius:
                              BorderRadius.circular(
                            18,
                          ),
                        ),

                        child: const Icon(
                          Icons.person,
                          size: 40,
                          color: Colors.white,
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(width: 18),

              Expanded(

                child: Column(

                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    Text(

                      character.fullName ?? '',

                      style: const TextStyle(

                        fontSize: 20,

                        fontWeight:
                            FontWeight.bold,

                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Container(

                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),

                      decoration: BoxDecoration(

                        color: Colors.amber
                            .withOpacity(0.2),

                        borderRadius:
                            BorderRadius.circular(
                          30,
                        ),
                      ),

                      child: Text(

                        character.hogwartsHouse ??
                            'Unknown House',

                        style: const TextStyle(

                          color: Colors.amber,

                          fontWeight:
                              FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white70,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}