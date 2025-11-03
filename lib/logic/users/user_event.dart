import 'package:equatable/equatable.dart';

abstract class UserEvents extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchUserData extends UserEvents {}

class UpdateUserData extends UserEvents{
  final String id;
  final String name;
  final String email;

  UpdateUserData(this.id, this.email, this.name);
  @override
  List<Object?> get porps => [id, email, name];
}