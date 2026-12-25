import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/item_model.dart';
import '../providers/item_provider.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.movieId});

  final int movieId;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DetailsProvider()..loadDetails(movieId),
      child: Scaffold(
        appBar: AppBar(title: const Text('Details')),
        body: Consumer<DetailsProvider>(
          builder: (context, provider, _) {
            if (provider.state == ViewState.loading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (provider.state == ViewState.error || provider.movie == null) {
              return Center(
                child: FilledButton(
                  onPressed: () => provider.loadDetails(movieId),
                  child: const Text('Retry'),
                ),
              );
            }
            return _DetailsBody(movie: provider.movie!);
          },
        ),
      ),
    );
  }
}

class _DetailsBody extends StatelessWidget {
  const _DetailsBody({required this.movie});

  final ItemModel movie;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final placeholder = ColoredBox(
      color: theme.colorScheme.surfaceContainerHighest,
      child: const Center(child: Icon(Icons.movie_outlined, size: 48)),
    );
    final runtime = movie.runtime ?? 0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AspectRatio(
              aspectRatio: 2 / 3,
              child: movie.posterUrl == null
                  ? placeholder
                  : Image.network(
                movie.posterUrl!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => placeholder,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(movie.title, style: theme.textTheme.headlineSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              Chip(label: Text('⭐ ${movie.rating.toStringAsFixed(1)}')),
              if (movie.releaseDate.isNotEmpty)
                Chip(label: Text(movie.releaseDate)),
              if (runtime > 0) Chip(label: Text('$runtime min')),
            ],
          ),
          const SizedBox(height: 16),
          Text('Overview', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(movie.overview.isEmpty ? 'No overview available.' : movie.overview),
        ],
      ),
    );
  }
}