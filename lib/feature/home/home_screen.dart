import 'package:flutter/material.dart';
import 'package:news_app/core/model/news_article_model.dart';
import 'package:news_app/core/service/get_news_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Article> trendingArticles = [];
  List<Article> headlineArticles = [];

  @override
  void initState() {
    super.initState();
    loadTrendingNews();
    loadHeadlineNews();
  }

  Future<void> loadTrendingNews() async {
    trendingArticles.addAll(await GetNewsService().getTrendingNews());
    if (!mounted) return;
    setState(() {});
  }

  Future<void> loadHeadlineNews() async {
    headlineArticles.addAll(await GetNewsService().getTrendingNews());
    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SizedBox(
              height: 275,
              width: double.infinity,
              child: Stack(
                children: [
                  // 1. صورة الخلفية
                  Image.asset(
                    'assets/images/top_heeadline_backgorund.png',
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),

                  // 2. شريط الكروت في الأسفل بطول ثابت 139
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: SizedBox(
                      height: 139,
                      child: ListView.builder(
                        padding: const EdgeInsets.only(left: 16, right: 4),
                        itemCount: headlineArticles.length,
                        scrollDirection: Axis.horizontal,
                        itemExtent: 247, // 235 (عرض الكارت) + 12 (المسافة)
                        itemBuilder: (context, index) {
                          final article = headlineArticles[index];

                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                height: 139,
                                color: Colors.grey.shade900,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    // صورة الخبر
                                    Image.network(
                                      article.urlToImage ?? '',
                                      fit: BoxFit.cover,
                                      cacheHeight: 400,
                                      cacheWidth: 400,
                                      loadingBuilder:
                                          (context, child, loadingProgress) {
                                            if (loadingProgress == null) {
                                              return child;
                                            }
                                            return const Center(
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                              ),
                                            );
                                          },
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return const Center(
                                              child: Icon(
                                                Icons.newspaper,
                                                size: 32,
                                                color: Colors.grey,
                                              ),
                                            );
                                          },
                                    ),

                                    // تدرج أسود عشان الكلام يبان واضح فوق الصورة
                                    Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            Colors.transparent,
                                            Colors.black.withValues(alpha: 0.8),
                                          ],
                                        ),
                                      ),
                                    ),

                                    // العنوان واللوجو في الأسفل
                                    Positioned(
                                      left: 10,
                                      right: 10,
                                      bottom: 10,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            article.title,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Row(
                                            children: [
                                              ClipOval(
                                                child: Image.network(
                                                  article.sourceLogoUrl,
                                                  width: 18,
                                                  height: 18,
                                                  cacheHeight: 40,
                                                  cacheWidth: 40,
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (_, _, _) =>
                                                      const Icon(
                                                        Icons.newspaper,
                                                        size: 18,
                                                        color: Colors.white70,
                                                      ),
                                                ),
                                              ),
                                              const SizedBox(width: 6),
                                              Expanded(
                                                child: Text(
                                                  article.source.name,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    color: Colors.white70,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPrototypeExtentList.builder(
            itemCount: trendingArticles.length,
            // عينة خفيفة لقياس طول العنصر مرة واحدة فقط
            prototypeItem: const ListTile(
              title: Text(
                '\n',
                maxLines: 2,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
              ),
              subtitle: Row(
                children: [
                  IconButton(
                    onPressed: null,
                    icon: Icon(Icons.bookmark_border_outlined),
                  ),
                ],
              ),
            ),
            itemBuilder: (BuildContext context, int index) => ListTile(
              leading: Image.network(
                trendingArticles[index].urlToImage ?? '',
                fit: BoxFit.fill,
                height: 150,
                width: 150,
                cacheWidth: 300,
                cacheHeight: 300,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) {
                    return child;
                  }

                  return const SizedBox(
                    height: 68,
                    width: 122,
                    child: Center(child: CircularProgressIndicator()),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    height: 150,
                    width: 150,
                    child: Icon(Icons.broken_image),
                  );
                },
              ),
              title: Text(
                trendingArticles[index].title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  overflow: TextOverflow.ellipsis,
                ),
                maxLines: 2,
              ),
              subtitle: Row(
                children: [
                  ClipOval(
                    child: Image.network(
                      trendingArticles[index].sourceLogoUrl,
                      width: 20,
                      height: 20,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.newspaper,
                          size: 20,
                          color: Colors.grey,
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      trendingArticles[index].source.name,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: const TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.bookmark_border_outlined),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
