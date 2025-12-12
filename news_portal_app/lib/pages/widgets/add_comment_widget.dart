import 'package:flutter/material.dart';
import 'package:news_portal_app/api/api_service.dart';

class AddCommentWidget extends StatefulWidget {
  final int newsId;
  const AddCommentWidget({super.key, required this.newsId});

  @override
  State<AddCommentWidget> createState() => _AddCommentWidgetState();
}

class _AddCommentWidgetState extends State<AddCommentWidget> {
  final c = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: c,
            decoration: const InputDecoration(
              hintText: "Tulis komentar...",
            ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.send),
          onPressed: send,
        ),
      ],
    );
  }

  void send() async {
    if (c.text.isEmpty) return;

    await ApiService.addComment(widget.newsId, c.text);
    c.clear();
    setState(() {});
  }
}
