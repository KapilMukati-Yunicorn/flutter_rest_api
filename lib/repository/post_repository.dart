import 'dart:convert';

import 'package:api_implementation/model/post_request_model.dart';
import 'package:http/http.dart' as http;

class PostReqRepository {
  Future<UserReqModel> postData(String title, int userId) async {
    final response = await http.post(
      Uri.parse("https://dummyjson.com/posts/add"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"title": title, "userId": userId}),
    );

    if (response.statusCode == 201) {
      final jsonData = jsonDecode(response.body);
      return UserReqModel.fromJson(jsonData);
    } else {
      throw Exception("error while uploading post");
    }
  }
}
