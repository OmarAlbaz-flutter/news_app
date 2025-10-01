import 'package:flutter/material.dart';
import 'package:news_app/models/news_model.dart';

class NewsImageCardWidget extends StatelessWidget {
  const NewsImageCardWidget({
    super.key,
    required this.news,
  });

  final NewsModel news;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: news.imageUrl != null
          ? Image.network(
              news.imageUrl!,
              fit: BoxFit.cover,
              width: double.infinity,
              height: 300,
            )
          : Image.network(
              "https://demofree.sirv.com/nope-not-here.jpg",
              fit: BoxFit.cover,
              width: double.infinity,
              height: 300,
            ),
    );
  }
}
