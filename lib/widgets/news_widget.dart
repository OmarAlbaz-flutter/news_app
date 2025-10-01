import 'package:flutter/material.dart';
import 'package:news_app/models/news_model.dart';
import 'package:news_app/screens/news_content.dart';
import 'package:news_app/widgets/news_image_card.dart';

class NewsWidget extends StatelessWidget {
  const NewsWidget({super.key, required this.news});

  final NewsModel news;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return NewsContent(news: news);
            },
          ),
        );
      },
      child: Column(
        children: [
          NewsImageCardWidget(news: news),
          SizedBox(height: 10),
          Text(
            news.title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            news.subTitle ?? '',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}
