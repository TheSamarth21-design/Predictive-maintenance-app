import 'package:flutter/foundation.dart';

class FavoriteItem {
  final String id;
  final String title;
  final String subtitle;
  final String type; // "machine", "document", "spare_part"
  final String route;

  FavoriteItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.type,
    required this.route,
  });
}

class FavoritesService extends ChangeNotifier {
  final Map<String, FavoriteItem> _favorites = {};
  final List<FavoriteItem> _recentItems = [];

  List<FavoriteItem> get favorites => _favorites.values.toList();
  List<FavoriteItem> get recentItems => List.unmodifiable(_recentItems);

  bool isFavorite(String id) => _favorites.containsKey(id);

  void toggleFavorite(FavoriteItem item) {
    if (_favorites.containsKey(item.id)) {
      _favorites.remove(item.id);
    } else {
      _favorites[item.id] = item;
    }
    notifyListeners();
  }

  void addRecent(FavoriteItem item) {
    _recentItems.removeWhere((i) => i.id == item.id);
    _recentItems.insert(0, item);
    if (_recentItems.length > 10) {
      _recentItems.removeLast();
    }
    notifyListeners();
  }
}

final favoritesService = FavoritesService();
