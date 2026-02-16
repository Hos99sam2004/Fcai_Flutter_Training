import 'package:dio/dio.dart';
import 'package:flutter_application_1/network/NewsItems.dart';
import 'package:flutter_application_1/network/endPoints.dart';

// import 'package:dio/dio.dart';
// import 'package:third_session/news_item.dart';
// class NewsService {
//   final _dio = Dio();
//   final String baseUrl = 'https://newsapi.org/v2/';
//   final String apiKey = '2331900ba9604bb79ac7c9943306ba6c';
//   Future<List<NewsItem>> getHeadlinesNews(String? category)
//   async {
//     final response = await _dio.get
//       ('$baseUrl/top-headlines?country=us&apiKey=$apiKey&category=$category');
//     if (response.statusCode == 200) {
//       List articles = response.data['articles'];
//       return articles.map((article) => NewsItem.fromJson(article)).toList();
//     } else {
//       throw Exception('Failed to load news');
//     }
//   }
// }
class Service {
  final Dio _dio;

  Service()
    : _dio = Dio(
        BaseOptions(
          baseUrl: Endpoints.BASE_URL,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

  // ignore: non_constant_identifier_names
  Future<List<Newsitems>> GetTopHeadlines(String catagory) async {
    try {
      final response = await _dio.get(
        Endpoints.Top_Headlines,
        queryParameters: {
          "country": "us",
          "category": "${catagory}",
          "apiKey": Endpoints.APIKey,
        },
      );

      if (response.statusCode == 200) {
        print("Success========================*****  ");
        print("response.data = " + response.data.toString());
        List articles = response.data["articles"];
        return articles.map((article) => Newsitems.fromJson(article)).toList();
      } else {
        print("Error========================*****  ");
        throw Exception("Server error: ${response.statusCode}");
      }
    } on DioException catch (e) {
      print("Error========================*****  ");
      print("e.message = " + e.message.toString());
      throw Exception("Network error: ${e.message}");
    }
  }
}
