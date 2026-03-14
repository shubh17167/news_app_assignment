import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';
import '../models/news_model.dart';

class ApiService {

  final String apiKey = "2b55b36f0705418cb636e349c0f8dbcd";

  Future<List<NewsArticle>> fetchNews() async {

  final box = Hive.box('newsBox');

  try {

    final url = Uri.parse(
        "https://newsapi.org/v2/top-headlines?country=us&apiKey=$apiKey");

    final response = await http.get(url);

    if (response.statusCode == 200) {

      final data = json.decode(response.body);

      List articles = data['articles'];

      print("API FETCH SUCCESS");

      // SAVE RAW JSON LIST
      await box.put('news', articles);

      print("CACHE SAVED: ${articles.length}");

      return articles
          .map((e) => NewsArticle.fromJson(e))
          .toList();
    }

  } catch (e) {

    print("API FAILED → USING CACHE");

  }

  final cached = box.get('news');

  if (cached != null) {

    print("CACHE FOUND");

    List cachedList = cached;

    return cachedList
        .map((e) => NewsArticle.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  print("NO CACHE FOUND");

  return [];
}
}