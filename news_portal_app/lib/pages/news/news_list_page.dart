import 'package:flutter/material.dart';
import 'package:news_portal_app/api/api_service.dart';
import 'package:news_portal_app/pages/news/news_detail_page.dart';
import 'package:news_portal_app/pages/news/add_news_page.dart';


class NewsListPage extends StatefulWidget {
  const NewsListPage({super.key});

  @override
  State<NewsListPage> createState() => _NewsListPageState();
}

class _NewsListPageState extends State<NewsListPage> {
  List news = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadNews();
  }

  void loadNews() async {
    news = await ApiService.getNews();
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Berita Hari Ini")),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddNewsPage()),
          ).then((_) => loadNews());
        },
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: news.length,
              itemBuilder: (_, i) {
                final item = news[i];
                return Card(
                  elevation: 2,
                  child: ListTile(
                    title: Text(item['title']),
                    subtitle: Text(item['content'],
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => NewsDetailPage(data: item),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
