import 'package:news_app/core/model/news_article_model.dart';
import 'package:news_app/core/datasource/remote_data/api_service.dart';

class GetNewsService {
  Future<List<Article>> getTrendingNews() async {
    final dio = ApiService();
    final response = await dio.get(
      endpoint: '/everything',
      queryParameters: {'to': '2026-12-21', 'from': '2026-12-18', 'q': 'trend'},
    );
    if (response.statusCode == 200) {
      final news = NewsArticleModel.fromJson(response.data);
      return news.articles;
    }
    return [];
  }

  Future<List<Article>> getHeadlineNews() async {
    final dio = ApiService();
    final response = await dio.get(
      endpoint: '/top-headlines',
      queryParameters: {'to': '2026-12-21', 'from': '2026-12-18', 'q': 'trend'},
    );
    if (response.statusCode == 200) {
      final news = NewsArticleModel.fromJson(response.data);
      return news.articles;
    }
    return [];
  }
}
