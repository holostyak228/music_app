import 'package:flutter/material.dart';
import '../models/track.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Track> favorites;

  const FavoritesScreen({
    super.key,
    required this.favorites,
  });

  @override
  Widget build(BuildContext context) {
    if (favorites.isEmpty) {
      return const Center(
        child: Text(
          "Нет избранных треков",
          style: TextStyle(fontSize: 18),
        ),
      );
    }

    return ListView.builder(
      itemCount: favorites.length,
      itemBuilder: (context, index) {
        final track = favorites[index];

        return ListTile(
          leading: Image.network(
            track.cover, // Исправлено: теперь берет правильное поле из модели
            width: 50,
            height: 50,
            fit: BoxFit.cover,
          ),
          title: Text(track.title),
          subtitle: Text(track.artist),
        );
      },
    );
  }
}