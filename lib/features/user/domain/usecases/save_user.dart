import 'package:flutter_doublev_test_app/features/user/domain/entities/user_entity.dart';
import 'package:flutter_doublev_test_app/features/user/domain/repositories/user_repository.dart';

class SaveUser {
  final UserRepository repository;

  SaveUser(this.repository);

  Future<void> call(UserEntity user) async {
    return await repository.saveUser(user);
  }
}
