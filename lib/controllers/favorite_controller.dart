import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'auth_controller.dart';

class FavoriteController extends GetxController {
  final Box _favBox = Hive.box('cartBox');
  final AuthController _authCtrl = Get.find<AuthController>();
  var favItems = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchFavorites();
  }

  void fetchFavorites() {
    String currentUser = _authCtrl.currentUsername.value;
    List allData = _favBox.values.toList();
    var filtered = allData
        .where((item) => item['username'] == currentUser)
        .toList();

    favItems.assignAll(
      filtered.map((e) => Map<String, dynamic>.from(e)).toList(),
    );
  }

  bool isFavorite(String animeId) {
    String currentUser = _authCtrl.currentUsername.value;
    String key = "${currentUser}_$animeId";
    return _favBox.containsKey(key);
  }

  void toggleFavorite(Map<String, dynamic> animeMap) {
    String currentUser = _authCtrl.currentUsername.value;
    String key = "${currentUser}_${animeMap['id']}";

    if (_favBox.containsKey(key)) {
      _favBox.delete(key);
    } else {
      Map<String, dynamic> newData = Map<String, dynamic>.from(animeMap);
      newData['username'] = currentUser;
      _favBox.put(key, newData);
    }

    fetchFavorites();
    favItems.refresh();
  }

  void removeFavoriteDirectly(String animeId) {
    String currentUser = _authCtrl.currentUsername.value;
    String key = "${currentUser}_$animeId";
    _favBox.delete(key);

    fetchFavorites();
    favItems.refresh();
  }
}
