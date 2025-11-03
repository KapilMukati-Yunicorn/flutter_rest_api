import 'dart:convert';

import 'package:api_implementation/model/user_mode.dart';
import 'package:http/http.dart' as http;

class UserRepo {
  Future<List<UserModel>> fetchUsersData() async {
    try {
      final response = await http.get(
        Uri.parse("https://69086d042d902d0651b040e7.mockapi.io/user"),
      );
      if (response.statusCode == 200) {
        final body = jsonDecode(response.body) as List;
        List<UserModel> usersData = body
            .map((p) => UserModel.fromJson(p))
            .toList();
        return usersData;
      } else {
        return <UserModel>[];
      }
    } catch (error) {
      throw Exception("Error: $error");
    }
  }

  Future<UserModel> updateUserData({
    required String id,
    required String name,
    required String email,
  }) async {
    try {
      final user = UserModel(name: name, email: email);

      final response = await http.put(
        Uri.parse("https://69086d042d902d0651b040e7.mockapi.io/user/$id"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(user.toJson()),
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        return UserModel.fromJson(jsonResponse);
      } else {
        throw Exception('Failed to update user. Status: ${response.statusCode}');
      }
    } catch (error) {
      throw Exception("Error updating user: $error");
    }
  }

}


// Future<void> _updatePosts(UpdatePosts event, Emitter<PostsState> emit)async{
//   emit(PostsLoadingState());
//   http.Response response = await postsRepository.updatePosts(id:event.id,title: event.title);
//   var postsModel = jsonDecode(response.body);
//
//   if(response.statusCode == 200){
//     emit(PostsUpdated(message: "Data updates"));
//   }else{
//     emit(PostsErrorState(message: postsModel['message'], postsStatus: PostsStatus.error));
//   }
// }