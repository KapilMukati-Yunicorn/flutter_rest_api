import 'dart:io';

import 'package:http/http.dart' as http;

class UploadImageRepo {
  Future<String> uploadImage(File imageFile) async {
    try {
      final request = http.MultipartRequest("POST", Uri.parse("https://api.escuelajs.co/api/v1/files/upload"));
      final image = await http.MultipartFile.fromPath("file", imageFile.path);

      request.files.add(image);

      final response = await request.send();

      if(response.statusCode == 201){
        return "success";
      }else{
        return "error";
      }
    } catch (error) {
      throw Exception(error);
    }
  }
}
