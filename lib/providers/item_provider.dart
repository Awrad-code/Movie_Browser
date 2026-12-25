import 'package:flutter/foundation.dart';

import '../models/item_model.dart';
import '../services/api_service.dart';

enum ViewState { loading, success, error, empty }

/// Base class: avoids notifying after the screen has been closed.
abstract class SafeNotifier extends ChangeNotifier {
  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  void safeNotify() {
    if (!_disposed) notifyListeners();
  }
}

class ItemProvider extends SafeNotifier {
  final ApiService _api = ApiService();

  ViewState state = ViewState.loading;
  List<ItemModel> movies = [];

  Future<void> loadMovies(int genreId) async {
    state = ViewState.loading;
    safeNotify();
    try {
      movies = await _api.getMoviesByGenre(genreId);
      state = movies.isEmpty ? ViewState.empty : ViewState.success;
    } catch (e) {
      debugPrint('loadMovies: ${e.runtimeType}');
      state = ViewState.error;
    }
    safeNotify();
  }
}

class DetailsProvider extends SafeNotifier {
  final ApiService _api = ApiService();

  ViewState state = ViewState.loading;
  ItemModel? movie;

  Future<void> loadDetails(int movieId) async {
    state = ViewState.loading;
    safeNotify();
    try {
      movie = await _api.getMovieDetails(movieId);
      state = ViewState.success;
    } catch (e) {
      debugPrint('loadDetails: ${e.runtimeType}');
      state = ViewState.error;
    }
    safeNotify();
  }
}