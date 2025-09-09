import 'package:equatable/equatable.dart';

import 'package:flutter_doublev_test_app/features/user/domain/entities/user_entity.dart';

abstract class UserCubitState extends Equatable {
  const UserCubitState();

  @override
  List<Object?> get props => [];
}

class UserInitial extends UserCubitState {}

class UserLoading extends UserCubitState {}

class UserLoaded extends UserCubitState {
  final List<UserEntity> users;

  const UserLoaded(this.users);

  @override
  List<Object?> get props => [users];
}

class UserError extends UserCubitState {
  final String message;

  const UserError(this.message);

  @override
  List<Object?> get props => [message];
}
