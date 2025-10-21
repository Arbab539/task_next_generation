import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:untitled/model/post_model.dart';

class ApiService {
  static const String baseUrl = "https://jsonplaceholder.org";

  Future<List<PostModel>> fetchPosts() async {
    final response = await http.get(Uri.parse("$baseUrl/posts"));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => PostModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load posts");
    }
  }
}
