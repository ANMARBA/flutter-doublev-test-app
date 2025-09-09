import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_doublev_test_app/core/presentation/routes/app_router.dart';
import 'package:flutter_doublev_test_app/features/user/data/datasources/local/user_local_datasource.dart';
import 'package:flutter_doublev_test_app/features/user/data/repositories/user_repository_impl.dart';
import 'package:flutter_doublev_test_app/features/user/domain/repositories/user_repository.dart';
import 'package:flutter_doublev_test_app/features/user/domain/usecases/get_users.dart';
import 'package:flutter_doublev_test_app/features/user/domain/usecases/save_user.dart';
import 'package:flutter_doublev_test_app/features/user/presentation/cubit/user_cubit.dart';

final locator = GetIt.I;
Future<void> setupLocator() async {
  //! Core
  locator.registerSingleton<AppRouter>(AppRouter());

  //! External
  locator.registerSingletonAsync<SharedPreferences>(
    () => SharedPreferences.getInstance(),
  );
  await locator.isReady<SharedPreferences>();

  //! DataSource
  locator.registerLazySingleton<UserLocalDataSource>(
    () => UserLocalDataSourceImpl(),
  );

  //! Repository
  locator.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(locator<UserLocalDataSource>()),
  );

  //! UseCases
  locator.registerLazySingleton(() => GetUsers(locator<UserRepository>()));
  locator.registerLazySingleton(() => SaveUser(locator<UserRepository>()));

  //! Cubit
  locator.registerFactory(
    () => UserCubit(
      getUsersUseCase: locator<GetUsers>(),
      saveUserUseCase: locator<SaveUser>(),
    ),
  );
}
