import 'package:equatable/equatable.dart';

abstract class PostReqEvent extends Equatable{
  @override
  List<Object?> get props => [];
}

class SubmitPost extends PostReqEvent{
  final String title;
  final int userId;
  SubmitPost({ required this.title, required this.userId});

  @override
  List<Object?> get props => [title, userId];
}
