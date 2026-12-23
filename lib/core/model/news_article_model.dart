import 'dart:convert';

class NewsArticleModel {
  final String status;
  final int totalResults;
  final List<Article> articles;

  NewsArticleModel({
    required this.status,
    required this.totalResults,
    required this.articles,
  });

  factory NewsArticleModel.fromRawJson(String str) =>
      NewsArticleModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NewsArticleModel.fromJson(Map<String, dynamic> json) =>
      NewsArticleModel(
        status: json["status"] as String? ?? '',
        totalResults: json["totalResults"] as int? ?? 0,
        articles: List<Article>.from(
          (json["articles"] as List? ?? []).map((x) => Article.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "totalResults": totalResults,
    "articles": List<dynamic>.from(articles.map((x) => x.toJson())),
  };
}

class Article {
  final Source source;
  final String? author;
  final String title;
  final String? description;
  final String url;
  final String? urlToImage;
  final DateTime publishedAt;
  final String? content;

  Article({
    required this.source,
    this.author,
    required this.title,
    this.description,
    required this.url,
    this.urlToImage,
    required this.publishedAt,
    this.content,
  });

  factory Article.fromRawJson(String str) => Article.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Article.fromJson(Map<String, dynamic> json) => Article(
    source: Source.fromJson(json["source"] as Map<String, dynamic>),
    author: json["author"] as String?,
    title: json["title"] as String? ?? '',
    description: json["description"] as String?,
    url: json["url"] as String? ?? '',
    urlToImage: json["urlToImage"] as String?,
    publishedAt: DateTime.parse(json["publishedAt"] as String),
    content: json["content"] as String?,
  );

  Map<String, dynamic> toJson() => {
    "source": source.toJson(),
    "author": author,
    "title": title,
    "description": description,
    "url": url,
    "urlToImage": urlToImage,
    "publishedAt": publishedAt.toIso8601String(),
    "content": content,
  };

  String get sourceLogoUrl {
    final uri = Uri.tryParse(url);
    final domain = uri?.host.replaceFirst('www.', '') ?? '';
    return 'https://cdn.brandfetch.io/domain/$domain?c=1idF4oo3-O7wlzzEcVt';
  }
}

class Source {
  final String? id;
  final String name;

  Source({this.id, required this.name});

  factory Source.fromRawJson(String str) => Source.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Source.fromJson(Map<String, dynamic> json) => Source(
    id: json["id"] as String?,
    name: json["name"] as String? ?? 'Unknown',
  );

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}
