import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const baseUrl = "http://10.0.2.2:8000/api"; // Android Emulator
  static String? token;

  // LOGIN
  static Future<bool> login(String email, String pass) async {
    final res = await http.post(
      Uri.parse("$baseUrl/login"),
      body: {"email": email, "password": pass},
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      token = data["token"];
      return true;
    }
    return false;
  }

  // REGISTER
  static Future<bool> register(String name, String email, String pass) async {
    final res = await http.post(
      Uri.parse("$baseUrl/register"),
      body: {"name": name, "email": email, "password": pass},
    );
    return res.statusCode == 201;
  }

  // GET NEWS
  static Future<List> getNews() async {
    final res = await http.get(Uri.parse("$baseUrl/news"));
    return jsonDecode(res.body);
  }

  // CREATE NEWS
  static Future<bool> createNews(String title, String content) async {
    final res = await http.post(
      Uri.parse("$baseUrl/news"),
      headers: {"Authorization": "Bearer $token"},
      body: {
        "title": title,
        "content": content,
      },
    );
    return res.statusCode == 201;
  }

  // GET COMMENTS
  static Future<List> getComments(int newsId) async {
    final res = await http.get(Uri.parse("$baseUrl/news/$newsId/comments"));
    return jsonDecode(res.body);
  }

  // ADD COMMENT
  static Future<bool> addComment(int id, String text) async {
    final res = await http.post(
      Uri.parse("$baseUrl/news/$id/comments"),
      headers: {"Authorization": "Bearer $token"},
      body: {"comment": text},
    );
    return res.statusCode == 201;
  }
}
