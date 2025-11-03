import 'package:api_implementation/logic/users/user_event.dart';
import 'package:api_implementation/logic/users/user_state.dart';
import 'package:api_implementation/model/user_mode.dart';
import 'package:api_implementation/repository/user_repo.dart';
import 'package:api_implementation/utils/user_status.dart';
import 'package:bloc/bloc.dart';

class UserBloc extends Bloc<UserEvents, UserState> {
  UserRepo userRepo = UserRepo();
  UserBloc() : super(UserState()) {
    on<FetchUserData>(_fetchUsersData);
    on<UpdateUserData>(_updateData);
  }

  void _fetchUsersData(UserEvents event, Emitter<UserState> emit) async {
    await userRepo
        .fetchUsersData()
        .then((value) {
          emit(
            state.copyWith(usersStatus: UsersStatus.success, userLists: value),
          );
        })
        .onError((error, stackTrace) {
          emit(
            state.copyWith(
              usersStatus: UsersStatus.failure,
              message: error.toString(),
            ),
          );
        });
  }

  Future<void> _updateData(UpdateUserData event, Emitter<UserState> emit) async {
    emit(state.copyWith(usersStatus: UsersStatus.loading));

    try {
      final updatedUser = await userRepo.updateUserData(
        id: event.id,
        name: event.name,
        email: event.email,
      );

      final updatedList = state.userLists
          ?.map((user) => user.id == event.id ? updatedUser : user)
          .toList();

      emit(
        state.copyWith(
          usersStatus: UsersStatus.success,
          userLists: updatedList,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          usersStatus: UsersStatus.failure,
          message: error.toString(),
        ),
      );
    }
  }

}
