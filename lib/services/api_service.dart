import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_model.dart';

class ApiService {
  static const String baseUrl = "http://127.0.0.1:8000";

  // 🔐 REGISTER
  static Future register(String name, String email, String password) async {
    final response = await http.post(
      Uri.parse("$baseUrl/register"),
      body: {"name": name, "email": email, "password": password},
    );

    return jsonDecode(response.body);
  }

  // 📥 GET POSTS ✅ (CE QUI TE MANQUE)
  static Future<List<Post>> getPosts() async {
    final response = await http.get(Uri.parse("$baseUrl/posts"));

    final data = jsonDecode(response.body);

    return List<Post>.from(data.map((e) => Post.fromJson(e)));
  }
}
