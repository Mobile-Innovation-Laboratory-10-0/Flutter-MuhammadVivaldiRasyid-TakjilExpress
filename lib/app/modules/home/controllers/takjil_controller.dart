import 'package:get/get.dart';
import '../../../data/models/takjil_model.dart';
import '../../../data/providers/takjil_provider.dart';
import '../../../data/services/storage_service.dart';

class TakjilController extends GetxController {
  var isLoading = true.obs;
  var takjilList = <Takjil>[].obs;
  var favorites = <dynamic>[].obs;
  
  final _provider = TakjilProvider();
  final _storage = StorageService();

  @override
  void onInit() {
    fetchData(); 
    loadFav();   
    super.onInit();
  }

  void fetchData() async {
    try {
      isLoading(true);
      var result = await _provider.fetchTakjil();
      takjilList.assignAll(result);
    } finally {
      isLoading(false);
    }
  }

  void loadFav() {
    favorites.assignAll(_storage.getFavorites());
  }

  void addToFavorite(Takjil t) {
    _storage.saveFavorite({
      'idMeal': t.id, 
      'strMeal': t.name, 
      'strMealThumb': t.image, 
      'price': t.price, 
      'note': '' 
    });
    loadFav(); 
    Get.snackbar("Berhasil", "${t.name} ditambah ke keranjang!");
  }

  void editNote(String id, String note) {
    _storage.updateNote(id, note);
    loadFav();
  }

  void removeFav(String id) {
    _storage.deleteFavorite(id);
    loadFav();
    Get.snackbar("Dihapus", "Item telah dihapus dari keranjang.");
  }
}