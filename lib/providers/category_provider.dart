import 'package:flutter/foundation.dart';

import '../models/category_model.dart';
import '../services/api_service.dart';

class CategoryProvider extends ChangeNotifier {
  final _api = ApiService();

  bool isLoading = false;
  String? error;
  List<CategoryModel> categories = [];

  Future<void> load() async {
    if (isLoading) return;
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      categories = await _api.getGenres();
    } catch (_) {
      error = 'Could not load categories.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
