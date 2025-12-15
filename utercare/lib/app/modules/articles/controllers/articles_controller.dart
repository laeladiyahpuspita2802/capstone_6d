import 'package:get/get.dart';
import 'package:utercare/app/data/services/api_service.dart';

class ArticlesController extends GetxController {
  // Instance of the ApiService to get articles
  final ApiService _apiService = Get.find();

  // Reactive variable to hold the list of articles
  var articles = <Map<String, dynamic>>[].obs;

  // Reactive variable to handle loading state
  var isLoading = true.obs;
  var searchQuery = ''.obs;

  // Method to fetch articles
Future<void> fetchArticles() async {
  try {
    isLoading(true);
    var fetchedArticles = await _apiService.getArticles();
    articles.assignAll(fetchedArticles);
  } catch (e) {
    Get.snackbar('Error', 'Failed to load articles');
  } finally {
    isLoading(false);
  }
}

List<Map<String, dynamic>> get filteredArticles {
  if (searchQuery.value.isEmpty) {
    return articles;
  } else {
    return articles.where((article) {
      final title = article['title']?.toLowerCase() ?? '';
      final query = searchQuery.value.toLowerCase();
      return title.contains(query);
    }).toList();
  }
}

  @override
  void onInit() {
    fetchArticles(); // Fetch articles when the controller is initialized
    super.onInit();
  }
}
