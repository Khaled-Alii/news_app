import 'package:flutter/material.dart';
import 'package:news_app/core/model/news_article_model.dart';
import 'package:news_app/core/service/get_news_service.dart';
import 'package:news_app/core/widgets/custom_elevated_button_widget.dart';
import 'package:news_app/feature/home/component/list_tile_article_component.dart';
import 'package:news_app/feature/home/component/trending_news_component.dart';
import 'package:news_app/feature/home/component/view_all_component.dart';
import 'package:news_app/feature/home/home_controller.dart';
import 'package:provider/provider.dart';

import '../../core/enum/request_status_enum.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<HomeController>(
      create: (BuildContext context) => HomeController()..init(),
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: TrendingNewsComponent()),
            SliverToBoxAdapter(
              child: ViewAllComponent.blackText(onPressed: () {}, title: 'Categories'),
            ),
            Consumer<HomeController>(
              builder: (BuildContext context, controller, Widget? child) {
                switch (controller.headlineArticleState) {
                  case null:
                    return Center(
                      child: CustomElevatedButtonWidget(
                        labelText: 'Fetch Data',
                        onPressed: () {
                          controller.loadHeadlineNews();
                        },
                      ),
                    );
                  case RequestStatusEnum.loading:
                    return const SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: CircularProgressIndicator(color: Colors.black),
                      ),
                    );
                  case RequestStatusEnum.failed:
                    return SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                controller.errorHeadlineArticles ??
                                    'Failed to fetch data',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.black,
                                ),
                                maxLines: 4,
                              ),
                            ),
                            IconButton(
                              onPressed: () async {
                                await controller.loadHeadlineNews();
                              },
                              icon: Icon(
                                Icons.refresh_rounded,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );

                  case RequestStatusEnum.success:
                    return SliverList.builder(
                      itemCount: controller.headlineArticles.length,
                      itemBuilder: (BuildContext context, int index) {
                        final article = controller.headlineArticles[index];
                        return ListTileArticleWidget(article: article);
                      },
                    );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
