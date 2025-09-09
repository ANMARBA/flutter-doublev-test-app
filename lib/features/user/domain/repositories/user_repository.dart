import 'package:flutter_doublev_test_app/features/user/domain/entities/user_entity.dart';

abstract class UserRepository {
  List<UserEntity> getUsers();
  Future<void> saveUser(UserEntity user);
}
