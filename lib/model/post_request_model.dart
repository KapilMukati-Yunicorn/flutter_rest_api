class UserReqModel {
  int? id;
  String? title;
  int? userId;

  UserReqModel({this.id, this.title, this.userId});

  UserReqModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    userId = json['userId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['userId'] = this.userId;
    return data;
  }
}
