import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/item_model.dart';
import '../providers/item_provider.dart';
import 'details_screen.dart';

class ItemsScreen extends StatelessWidget {
  // Defaults (28 = Action) are for testing until Home passes real values.
  const ItemsScreen({super.key, this.genreId = 28, this.genreName = 'Action'});

  final int genreId;
  final String genreName;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ChangeNotifierProvider(
      create: (_) => ItemProvider()..loadMovies(genreId),
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(genreName),
              Text('Movies in this genre', style: textTheme.bodySmall),
            ],
          ),
        ),
        body: Consumer<ItemProvider>(
          builder: (context, provider, _) {
            switch (provider.state) {
              case ViewState.loading:
                return const Center(child: CircularProgressIndicator());
              case ViewState.error:
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Something went wrong'),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: () => provider.loadMovies(genreId),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              case ViewState.empty:
                return const Center(child: Text('No movies found'));
              case ViewState.success:
                return GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.55,
                  ),
                  itemCount: provider.movies.length,
                  itemBuilder: (context, i) =>
                      _MovieCard(movie: provider.movies[i]),
                );
            }
          },
        ),
      ),
    );
  }
}

class _MovieCard extends StatelessWidget {
  const _MovieCard({required this.movie});

  final ItemModel movie;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final placeholder = ColoredBox(
      color: colors.surfaceContainerHighest,
      child: const Center(child: Icon(Icons.movie_outlined)),
    );

    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DetailsScreen(movieId: movie.id)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox.expand(
                child: movie.posterUrl == null
                    ? placeholder
                    : Image.network(
                  movie.posterUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => placeholder,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            movie.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text('⭐ ${movie.rating.toStringAsFixed(1)}'),
        ],
      ),
    );
  }
}