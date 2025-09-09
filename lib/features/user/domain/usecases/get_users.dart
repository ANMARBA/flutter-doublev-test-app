import 'package:flutter_doublev_test_app/features/user/domain/entities/user_entity.dart';
import 'package:flutter_doublev_test_app/features/user/domain/repositories/user_repository.dart';

class GetUsers {
  final UserRepository repository;

  GetUsers(this.repository);

  List<UserEntity> call() {
    return repository.getUsers();
  }
}
