import 'package:material_ui/material_ui.dart';
import 'package:api/models/anime.dart';
import 'package:api/services/anime_service.dart';

class AnimeList extends StatelessWidget {
  const AnimeList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Anime List'),
      ),
      body: FutureBuilder<List<Anime>>(
        future: AnimeService().fetchAnimeList(),
        builder: ((context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
        else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(child: Text('No anime found'));
        }
        else {
          final animeList = snapshot.data!;
          return ListView.builder(
            itemCount: animeList.length,
            itemBuilder: (context, index) {
              final anime = animeList[index];
              return ListTile(
                title: Text(anime.title),
                subtitle: Text(anime.synopsis ?? 'No synopsis available'),
                leading: anime.imageUrl == null
                    ? const Icon(Icons.image_not_supported)
                    : Image.network(anime.imageUrl!),
              );
            },
          );
        }
      }))
    );
  }
}