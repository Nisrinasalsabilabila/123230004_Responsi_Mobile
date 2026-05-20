import 'package:get/get.dart';
import '../models/anime_model.dart';
import '../services/api_service.dart';

class HomeController extends GetxController {
  var isLoading = true.obs;
  var animeList = <Anime>[].obs;
  final ApiService _apiService = ApiService();

  @override
  void onInit() {
    loadAnimeData();
    super.onInit();
  }

  void loadAnimeData() async {
    try {
      isLoading(true);
      var result = await _apiService.fetchAllAnime();
      animeList.assignAll(result);
    } catch (e) {
      Get.snackbar("Error Data", "Gagal mengambil database streaming");
    } finally {
      isLoading(false);
    }
  }
}
