import 'package:flutter/material.dart';
import 'package:news_app/models/news_model.dart';
import 'package:news_app/widgets/error_message_widget.dart';
import 'package:news_app/widgets/news_image_card.dart';

class NewsContent extends StatelessWidget {
  const NewsContent({super.key, required this.news});
  final NewsModel news;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            NewsImageCardWidget(news: news),
            SizedBox(
              height: 20,
            ),
            news.content != null
                ? Text(
                    news.content!,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 10,
                    overflow: TextOverflow.ellipsis,
                  )
                : ErrorMessage(
                    error: "Content Not Available",
                  ),
          ],
        ),
      ),
    );
  }
}
