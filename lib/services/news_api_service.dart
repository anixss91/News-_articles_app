import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/articale_model.dart';

class NewsApiService {
  static const String apiKey = 'eb33cee3d8c149a7a08fe6856713a9b4';

  static Future<List<Article>> fetchNews(String category) async {
    final uri = Uri.parse(
      'https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=$apiKey',
    );
    try {
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final articles = data['articles'] as List;
        return articles.map((json) => Article.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load News: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}
