import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/news_model.dart';
import '../widgets/news_card.dart';
import 'details_screen.dart';

class HeadlinesScreen extends StatefulWidget {
  const HeadlinesScreen({super.key});

  @override
  State<HeadlinesScreen> createState() => _HeadlinesScreenState();
}

class _HeadlinesScreenState extends State<HeadlinesScreen> {

  late Future<List<NewsArticle>> futureNews;

  @override
  void initState() {
    super.initState();
    futureNews = ApiService().fetchNews();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("HEADLINES"),
      ),

      body: Column(
        children: [

          // Offline Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            color: Colors.orange,
            child: const Text(
              "Offline Mode - Showing cached news",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white),
            ),
          ),

          Expanded(
            child: FutureBuilder<List<NewsArticle>>(

              future: futureNews,

              builder: (context, snapshot) {

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                final articles = snapshot.data ?? [];

                if (articles.isEmpty) {
                  return const Center(
                    child: Text(
                      "No news available offline.\nConnect to internet once.",
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    setState(() {
                      futureNews = ApiService().fetchNews();
                    });
                  },

                  child: ListView.builder(
                    itemCount: articles.length,

                    itemBuilder: (context, index) {

                      final article = articles[index];

                      return NewsCard(
                        article: article,

                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailsScreen(article: article),
                            ),
                          );
                        },

                      );

                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}