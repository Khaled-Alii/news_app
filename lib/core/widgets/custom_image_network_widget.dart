import 'package:flutter/material.dart';

class CustomImageNetworkWidget extends StatelessWidget {
  const CustomImageNetworkWidget({super.key, required this.imageUrl});
  final String? imageUrl;
  static const placeholder = ColoredBox(
    color: Color(0xFFEEEEEE),
    child: Center(child: Icon(Icons.broken_image, color: Colors.grey)),
  );
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: (imageUrl == null || imageUrl!.trim().isEmpty)
          ? placeholder
          : Image.network(
        imageUrl!,
        fit: BoxFit.cover,
        cacheWidth: 300,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return const ColoredBox(
            color: Color(0xFFEEEEEE),
            child: Center(
              child: SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.black,
                ),
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) => placeholder,
      ),
    );
  }
}

//                               Image.network(
//                                             article.urlToImage ?? '',
//                                             fit: BoxFit.cover,
//                                             cacheWidth: 500,
//                                             loadingBuilder:
//                                                 (
//                                                   context,
//                                                   child,
//                                                   loadingProgress,
//                                                 ) {
//                                                   if (loadingProgress == null) {
//                                                     return child;
//                                                   }
//                                                   return const Center(
//                                                     child:
//                                                         CircularProgressIndicator(
//                                                           strokeWidth: 2,
//                                                         ),
//                                                   );
//                                                 },
//                                             errorBuilder:
//                                                 (context, error, stackTrace) {
//                                                   return const Center(
//                                                     child: Icon(
//                                                       Icons.newspaper,
//                                                       size: 32,
//                                                       color: Colors.grey,
//                                                     ),
//                                                   );
//                                                 },
//                                           )
