import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_doublev_test_app/core/presentation/routes/routes.dart';
import 'package:flutter_doublev_test_app/features/user/domain/entities/user_entity.dart';
import 'package:flutter_doublev_test_app/features/user/presentation/cubit/user_cubit.dart';
import 'package:flutter_doublev_test_app/features/user/presentation/cubit/user_cubit_state.dart';

class UserListPage extends StatelessWidget {
  static const String routePath = '/';
  static const String routeName = 'userList';

  const UserListPage({super.key});

  void _goToForm(BuildContext context) async {
    final result = await context.push(UserFormPage.routePath);
    if (result is UserEntity) {
      context.read<UserCubit>().addUser(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Usuarios')),
      body: BlocBuilder<UserCubit, UserCubitState>(
        builder: (context, state) {
          if (state is UserLoading || state is UserInitial) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is UserLoaded) {
            if (state.users.isEmpty) {
              return const Center(
                child: Text(
                  'No hay usuarios registrados',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: state.users.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final user = state.users[index];
                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.shade100,
                      child: Text(
                        user.firstName.isNotEmpty
                            ? user.firstName[0].toUpperCase()
                            : '?',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    title: Text(
                      '${user.firstName} ${user.lastName}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(
                      'Nacimiento: ${user.birthDate.day}/${user.birthDate.month}/${user.birthDate.year}',
                    ),
                    onTap: () =>
                        context.push(UserSummaryPage.routePath, extra: user),
                  ),
                );
              },
            );
          } else if (state is UserError) {
            return Center(child: Text(state.message));
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _goToForm(context),
        label: const Text('Agregar usuario'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
