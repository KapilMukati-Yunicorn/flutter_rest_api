import 'package:api_implementation/logic/user_req/post_req_event.dart';
import 'package:api_implementation/logic/user_req/post_req_state.dart';
import 'package:api_implementation/repository/post_repository.dart';
import 'package:api_implementation/utils/post_req_status.dart';
import 'package:bloc/bloc.dart';

class PostBloc extends Bloc<PostReqEvent, PostReqState>{
  PostReqRepository repository = PostReqRepository();
  PostBloc() : super(PostReqState()){
    on<SubmitPost>(_submitPost);
  }

  void _submitPost(SubmitPost event, Emitter<PostReqState> emit) async{
    emit(state.copyWith(postReqStatus: PostReqStatus.loading));
    try{
        final post = await repository.postData(
          event.title,
          event.userId,
        );

        emit(state.copyWith(
           postReqStatus: PostReqStatus.loaded,
           post: post,
        ));
    }catch(error){
      emit(state.copyWith(
          postReqStatus: PostReqStatus.failure,
          message: error.toString(),
      ));
    }

  }
}