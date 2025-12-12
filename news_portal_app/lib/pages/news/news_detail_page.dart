import 'package:flutter/material.dart';
import 'package:news_portal_app/api/api_service.dart';
import 'package:news_portal_app/pages/widgets/add_comment_widget.dart';

class NewsDetailPage extends StatelessWidget {
  final Map data;
  const NewsDetailPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(data['title'])),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(data['content'],
                style: const TextStyle(fontSize: 16, height: 1.5)),
            const Divider(height: 40),
            const Text("Komentar", style: TextStyle(fontSize: 18)),
            Expanded(
              child: FutureBuilder(
                future: ApiService.getComments(data['id']),
                builder: (_, snap) {
                  if (!snap.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final comments = snap.data!;
                  return ListView.builder(
                    itemCount: comments.length,
                    itemBuilder: (_, i) => ListTile(
                      title: Text(comments[i]['user']['name']),
                      subtitle: Text(comments[i]['comment']),
                    ),
                  );
                },
              ),
            ),
            AddCommentWidget(newsId: data['id']),
          ],
        ),
      ),
    );
  }
}
