import 'package:flutter/foundation.dart';
import 'package:news_app/core/enum/request_status_enum.dart';
import 'package:news_app/core/model/news_article_model.dart';
import 'package:news_app/core/service/get_news_service.dart';

class HomeController extends ChangeNotifier {
  final GetNewsService _newsService = GetNewsService();

  List<Article> _trendingArticles = [];
  List<Article> _headlineArticles = [];

  List<Article> get trendingArticles => _trendingArticles;
  List<Article> get headlineArticles => _headlineArticles;
  String? errorTrendingArticles;
  String? errorHeadlineArticles;

  bool _isDisposed = false;

  RequestStatusEnum? trendingArticleState;
  RequestStatusEnum? headlineArticleState;

  void _safeNotify() {
    if (!_isDisposed) notifyListeners();
  }

  Future<void> loadTrendingNews() async {
    if (trendingArticleState == RequestStatusEnum.loading) return;

    try {
      trendingArticleState = RequestStatusEnum.loading;

      final result = await _newsService.getTrendingNews();

      _trendingArticles = List.unmodifiable(result);
      trendingArticleState = RequestStatusEnum.success;
    } catch (e) {
      debugPrint('Error loading trending news: $e');
      errorTrendingArticles = 'Error loading trending news: $e';
      trendingArticleState = RequestStatusEnum.failed;
    } finally {
      _safeNotify();
    }
  }

  Future<void> loadHeadlineNews() async {
    if (headlineArticleState == RequestStatusEnum.loading) return;

    try {
      headlineArticleState = RequestStatusEnum.loading;

      final result = await _newsService.getHeadlineNews();

      _headlineArticles = List.unmodifiable(result);
      headlineArticleState = RequestStatusEnum.success;
    } catch (e, s) {
      headlineArticleState = RequestStatusEnum.failed;
      debugPrint('Error loading headline news: $e\n$s');
      errorHeadlineArticles = 'Error loading headline news: $e';
    } finally {
      _safeNotify();
    }
  }

  Future<void> init() async {
    await Future.wait([loadTrendingNews(), loadHeadlineNews()]);
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
