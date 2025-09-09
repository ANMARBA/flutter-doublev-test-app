import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import 'package:flutter_doublev_test_app/features/user/domain/entities/address_entity.dart';
import 'package:flutter_doublev_test_app/features/user/domain/entities/user_entity.dart';

class AddressFormPage extends StatefulWidget {
  static const String routePath = '/address-form';
  static const String routeName = 'addressForm';

  final UserEntity user;

  const AddressFormPage({super.key, required this.user});

  @override
  State<AddressFormPage> createState() => _AddressFormPageState();
}

class _AddressFormPageState extends State<AddressFormPage> {
  final _formKey = GlobalKey<FormState>();

  final _countryController = TextEditingController();
  final _stateController = TextEditingController();
  final _cityController = TextEditingController();
  final _streetController = TextEditingController();

  final List<AddressEntity> _addresses = [];

  void _addAddress() {
    if (_formKey.currentState!.validate()) {
      final newAddress = AddressEntity(
        id: const Uuid().v4(),
        country: _countryController.text,
        state: _stateController.text,
        city: _cityController.text,
        street: _streetController.text,
      );

      setState(() {
        _addresses.add(newAddress);
        _countryController.clear();
        _stateController.clear();
        _cityController.clear();
        _streetController.clear();
      });
    }
  }

  void _finish() {
    final updatedUser = widget.user.copyWith(addresses: _addresses);
    context.pop(updatedUser);
  }

  @override
  void dispose() {
    _countryController.dispose();
    _stateController.dispose();
    _cityController.dispose();
    _streetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Direcciones')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _countryController,
                    decoration: const InputDecoration(
                      labelText: 'País',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        (v == null || v.isEmpty) ? 'Ingrese país' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _stateController,
                    decoration: const InputDecoration(
                      labelText: 'Departamento',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => (v == null || v.isEmpty)
                        ? 'Ingrese departamento'
                        : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _cityController,
                    decoration: const InputDecoration(
                      labelText: 'Municipio',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        (v == null || v.isEmpty) ? 'Ingrese municipio' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _streetController,
                    decoration: const InputDecoration(
                      labelText: 'Dirección física',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        (v == null || v.isEmpty) ? 'Ingrese dirección' : null,
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.add),
                      label: const Text('Agregar dirección'),
                      onPressed: _addAddress,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _addresses.isEmpty
                  ? const Center(child: Text('No has agregado direcciones'))
                  : ListView.separated(
                      itemCount: _addresses.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (context, index) {
                        final addr = _addresses[index];
                        return ListTile(
                          leading: const Icon(Icons.home),
                          title: Text('${addr.street}, ${addr.city}'),
                          subtitle: Text('${addr.state}, ${addr.country}'),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _addresses.isNotEmpty ? _finish : null,
                child: const Text('Finalizar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
