class NewsArticle {

  final String title;
  final String description;
  final String imageUrl;
  final String source;

  NewsArticle({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.source,
  });


  factory NewsArticle.fromJson(Map<String, dynamic> json) {

  return NewsArticle(
    title: json['title'] ?? "No Title Available",
    description: json['description'] ?? "No Description Available",
    imageUrl: json['urlToImage'] ??
        "https://via.placeholder.com/600x400?text=No+Image",
    source: json['source']?['name'] ?? "Unknown Source",
  );
}
}