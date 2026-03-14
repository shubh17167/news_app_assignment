import 'package:flutter/material.dart';
import '../models/news_model.dart';

class DetailsScreen extends StatelessWidget {

  final NewsArticle article;

  const DetailsScreen({
    super.key,
    required this.article,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Image.network(article.imageUrl),

              const SizedBox(height: 20),

              Text(
                article.title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(article.description),

            ],
          ),
        ),
      ),
    );
  }
}