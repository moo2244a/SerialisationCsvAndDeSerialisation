import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:post_api/models/post_model.dart';

class ApiHelper {
  static Future<List<PostModel>> getPosts() async {
    final response = await http.get(Uri.parse("https://dummyjson.com/posts"));
    final body = response.body;
    final fromJson = jsonDecode(body);

    final List posts = fromJson["posts"];
    final postModel = posts.map((toElement) => PostModel.fromJson(toElement));
    return postModel.toList();
  }
}
