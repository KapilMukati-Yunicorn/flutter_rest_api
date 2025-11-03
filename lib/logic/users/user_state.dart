import 'package:api_implementation/model/user_mode.dart';
import 'package:api_implementation/utils/user_status.dart';
import 'package:equatable/equatable.dart';

class UserState extends Equatable {
  final List<UserModel>? userLists;
  final UsersStatus usersStatus;
  final String message;
  const UserState({
    this.userLists,
    this.usersStatus = UsersStatus.loading,
    this.message = ""
  });

  UserState copyWith({
    final List<UserModel>? userLists,
    final UsersStatus? usersStatus,
    final String? message,
  }) {
    return UserState(
      userLists: userLists?? this.userLists,
      usersStatus: usersStatus ?? this.usersStatus,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [userLists, usersStatus, message];
}
