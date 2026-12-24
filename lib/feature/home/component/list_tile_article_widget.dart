import 'package:flutter/material.dart';
import 'package:news_app/core/model/news_article_model.dart';
import 'package:news_app/core/utils/date_formatter.dart';
import 'package:news_app/core/widgets/custom_image_network_widget.dart';

class ListTileArticleWidget extends StatelessWidget {
  const ListTileArticleWidget({super.key, required this.article});
  final Article article;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SizedBox(
        height: 68,
        width: 122,
        child: CustomImageNetworkWidget(imageUrl: article.urlToImage),
      ),
      title: Text(
        article.title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          overflow: TextOverflow.ellipsis,
        ),
        maxLines: 2,
      ),
      subtitle: Row(
        children: [
          Image.network(
            article.sourceLogoUrl,
            width: 20,
            height: 20,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(Icons.newspaper, size: 20, color: Colors.grey);
            },
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Row(
              children: [
                Flexible(
                  child: Text(
                    article.source.name,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 15),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  DateFormatter.timeAgo(
                    article.publishedAt,
                  ),
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Colors.black
                  ),
                )
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.bookmark_border_outlined),
          ),
        ],
      ),
    );
  }
}
