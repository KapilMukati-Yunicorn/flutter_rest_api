import 'package:api_implementation/model/post_request_model.dart';
import 'package:api_implementation/utils/post_req_status.dart';
import 'package:equatable/equatable.dart';

class PostReqState extends Equatable {
  final PostReqStatus postReqStatus;
  final UserReqModel? post;
  final String message;

  const PostReqState({
    this.postReqStatus = PostReqStatus.loading,
    this.post,
    this.message = '',
  });

  PostReqState copyWith({
    final PostReqStatus? postReqStatus,
    final UserReqModel? post,
    final String? message,
  }) {
    return PostReqState(
      postReqStatus: postReqStatus ?? this.postReqStatus,
      post: post ?? this.post,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [postReqStatus, message];
}
