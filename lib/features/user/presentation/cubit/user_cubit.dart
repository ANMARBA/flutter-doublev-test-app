import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_doublev_test_app/features/user/domain/entities/user_entity.dart';
import 'package:flutter_doublev_test_app/features/user/domain/usecases/get_users.dart';
import 'package:flutter_doublev_test_app/features/user/domain/usecases/save_user.dart';
import 'package:flutter_doublev_test_app/features/user/presentation/cubit/user_cubit_state.dart';

class UserCubit extends Cubit<UserCubitState> {
  final GetUsers getUsersUseCase;
  final SaveUser saveUserUseCase;

  UserCubit({
    required this.getUsersUseCase,
    required this.saveUserUseCase,
  }) : super(UserInitial());

  void loadUsers() {
    emit(UserLoading());
    try {
      final users = getUsersUseCase();
      emit(UserLoaded(users));
    } catch (e) {
      emit(const UserError('Error al cargar usuarios'));
    }
  }

  Future<void> addUser(UserEntity user) async {
    if (state is UserLoaded) {
      final currentUsers = List<UserEntity>.from((state as UserLoaded).users);
      currentUsers.add(user);
      emit(UserLoaded(currentUsers));
      await saveUserUseCase(user);
    }
  }
}
