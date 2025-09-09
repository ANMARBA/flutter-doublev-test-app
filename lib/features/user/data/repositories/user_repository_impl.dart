import 'package:flutter_doublev_test_app/features/user/data/datasources/local/user_local_datasource.dart';
import 'package:flutter_doublev_test_app/features/user/data/models/user_model.dart';
import 'package:flutter_doublev_test_app/features/user/domain/entities/user_entity.dart';
import 'package:flutter_doublev_test_app/features/user/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UserLocalDataSource localDataSource;

  UserRepositoryImpl(this.localDataSource);

  @override
  List<UserEntity> getUsers() {
    final rawUsers = localDataSource.getUsersRaw();
    return rawUsers.map((json) => UserModel.fromJson(json)).toList();
  }

  @override
  Future<void> saveUser(UserEntity user) async {
    final users = getUsers();
    final userModels = users.map((u) => UserModel.fromEntity(u)).toList();

    userModels.add(UserModel.fromEntity(user));

    await localDataSource.saveUsersRaw(
      userModels.map((u) => u.toJson()).toList(),
    );
  }
}
