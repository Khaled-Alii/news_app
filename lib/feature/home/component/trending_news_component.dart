import 'package:flutter/material.dart';
import 'package:news_app/core/enum/request_status_enum.dart';
import 'package:news_app/core/model/news_article_model.dart';
import 'package:news_app/core/utils/date_formatter.dart';
import 'package:news_app/core/widgets/custom_elevated_button_widget.dart';
import 'package:news_app/core/widgets/custom_image_network_widget.dart';
import 'package:news_app/feature/home/home_controller.dart';
import 'package:provider/provider.dart';

class TrendingNewsComponent extends StatelessWidget {
  const TrendingNewsComponent({super.key});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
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
          Positioned.fill(
            top: 58,
            child: Column(
              children: [
                Image.asset('assets/images/Vector (1).png', height: 17),
                SizedBox(height: 15.5),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Trending News',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'View all',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12),
                SizedBox(
                  height: 139,
                  child: Consumer<HomeController>(
                    builder: (BuildContext context, controller, Widget? child) {
                      switch (controller.trendingArticleState) {
                        case null:
                          return Center(
                            child: CustomElevatedButtonWidget(
                              labelText: 'Fetch Data',
                              onPressed: () async {
                                await controller.loadTrendingNews();
                              },
                            ),
                          );

                        case RequestStatusEnum.loading:
                          return const Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          );
                        case RequestStatusEnum.failed:
                          return Center(
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    controller.errorTrendingArticles ??
                                        'Failed to fetch data',
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.white,
                                    ),
                                    maxLines: 4,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () async {
                                    await controller.loadTrendingNews();
                                  },
                                  icon: Icon(
                                    Icons.refresh_rounded,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          );

                        case RequestStatusEnum.success:
                          return ListView.builder(
                            padding: const EdgeInsets.only(left: 16, right: 4),
                            itemCount: controller.trendingArticles.length,
                            scrollDirection: Axis.horizontal,
                            itemExtent: 247, // 235 (عرض الكارت) + 12 (المسافة)
                            itemBuilder: (context, index) {
                              final article =
                                  controller.trendingArticles[index];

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
                                        Container(
                                          decoration: BoxDecoration(
                                            border: BoxBorder.all(
                                              width: 1,
                                              color: Colors.white,
                                            ),
                                          ),
                                          child: CustomImageNetworkWidget(
                                            imageUrl: article.urlToImage,
                                          ),
                                        ),

                                        // تدرج أسود عشان الكلام يبان واضح فوق الصورة
                                        Positioned.fill(
                                          child: Container(
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                begin: Alignment.topCenter,
                                                end: Alignment.bottomCenter,
                                                colors: [
                                                  Colors.transparent,
                                                  Colors.black.withValues(
                                                    alpha: 0.8,
                                                  ),
                                                ],
                                              ),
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
                                                            color:
                                                                Colors.white70,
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
                                                  Text(
                                                    DateFormatter.timeAgo(
                                                      article.publishedAt,
                                                    ),
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w400,
                                                      color: Color(0XFFFFFCFC)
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
                          );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
