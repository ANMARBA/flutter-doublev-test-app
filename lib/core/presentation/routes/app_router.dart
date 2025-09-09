import 'package:go_router/go_router.dart';

import 'package:flutter_doublev_test_app/core/presentation/routes/routes.dart';
import 'package:flutter_doublev_test_app/features/user/domain/entities/user_entity.dart';

class AppRouter {
  final goRouter = GoRouter(
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: UserListPage.routePath,
        name: UserListPage.routeName,
        builder: (context, state) => const UserListPage(),
      ),
      GoRoute(
        path: UserFormPage.routePath,
        name: UserFormPage.routeName,
        builder: (context, state) => const UserFormPage(),
      ),
      GoRoute(
        path: AddressFormPage.routePath,
        name: AddressFormPage.routeName,
        builder: (context, state) {
          final user = state.extra as UserEntity;
          return AddressFormPage(user: user);
        },
      ),
      GoRoute(
        path: UserSummaryPage.routePath,
        name: UserSummaryPage.routeName,
        builder: (context, state) {
          final user = state.extra as UserEntity;
          return UserSummaryPage(user: user);
        },
      ),
    ],
  );
}
