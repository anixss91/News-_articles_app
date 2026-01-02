import 'package:get/get.dart';
import '../models/articale_model.dart';
import '../services/news_api_service.dart';

class NewsController extends GetxController {
  var articles = <Article>[].obs;
  var isLoading = false.obs;

  //Fetch articles by category
  void fetchArticles(String category) async {
    if (category.isEmpty) {
      return;
    }
    isLoading.value = true;
    try {
      articles.value = await NewsApiService.fetchNews(category);
    } catch (e) {
      articles.value = [];
      Get.snackbar('error', 'failed to load News: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
