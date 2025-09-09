import 'package:flutter/material.dart';

import 'package:flutter_doublev_test_app/features/user/domain/entities/user_entity.dart';

class UserSummaryPage extends StatelessWidget {
  static const String routePath = '/user-summary';
  static const String routeName = 'userSummary';

  final UserEntity user;

  const UserSummaryPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resumen del Usuario')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                title: Text(
                  '${user.firstName} ${user.lastName}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  'Nacimiento: ${user.birthDate.day}/${user.birthDate.month}/${user.birthDate.year}',
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Direcciones:',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            if (user.addresses.isEmpty)
              const Text('No tiene direcciones registradas')
            else
              ...user.addresses.map(
                (addr) => Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    leading: const Icon(Icons.home),
                    title: Text(addr.street),
                    subtitle: Text(
                      '${addr.city}, ${addr.state}, ${addr.country}',
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
