import 'package:dio/dio.dart';
import 'package:news_app/models/news_model.dart';

class NewsService {
  final Dio dio;

  NewsService(this.dio);

  String apiKey = 'c03f4ee9643e4580b116ac07ed1ce757';
  String domain = 'https://newsapi.org/v2/top-headlines';
  Future<List<NewsModel>> getTopHeadLines({required String category}) async {
    try {
      Response response = await dio.get(
        "$domain?apiKey=$apiKey&country=us&category=$category",
      );

      Map<String, dynamic> jsonData = response.data;
      List<dynamic> articles = jsonData['articles'];

      List<NewsModel> articlesList = [];

      for (var article in articles) {
        NewsModel newsModel = NewsModel.fromJson(article);
        articlesList.add(newsModel);
      }
      return articlesList;
    } catch (e) {
      return [];
    }
  }
}
