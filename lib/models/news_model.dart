class NewsModel {
  final String? imageUrl;
  final String title;
  final String? subTitle;
  final String? content;

  NewsModel({
    required this.content,
    required this.imageUrl,
    required this.title,
    required this.subTitle,
  });

  factory NewsModel.fromJson(json) {
    return NewsModel(
      imageUrl: json['urlToImage'],
      title: json['title'],
      subTitle: json['description'],
      content: json['content'],
    );
  }
}
