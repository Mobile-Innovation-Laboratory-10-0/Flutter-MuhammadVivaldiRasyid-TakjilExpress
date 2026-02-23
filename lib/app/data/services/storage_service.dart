import 'package:get_storage/get_storage.dart';

class StorageService {
  final _storage = GetStorage();
  final _key = 'fav_takjil';

  List<dynamic> getFavorites() {
    return _storage.read(_key) ?? [];
  }

  void saveFavorite(Map<String, dynamic> data) {
    List favs = getFavorites();
    favs.add(data);
    _storage.write(_key, favs);
  }

  void updateNote(String id, String note) {
    List favs = getFavorites();
    int idx = favs.indexWhere((item) => item['idMeal'] == id);
    if (idx != -1) {
      favs[idx]['note'] = note;
      _storage.write(_key, favs);
    }
  }

  void deleteFavorite(String id) {
    List favs = getFavorites();
    favs.removeWhere((item) => item['idMeal'] == id);
    _storage.write(_key, favs);
  }
}