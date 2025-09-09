import 'package:equatable/equatable.dart';

import 'package:flutter_doublev_test_app/features/user/domain/entities/address_entity.dart';

class UserEntity extends Equatable {
  final String id;
  final String firstName;
  final String lastName;
  final DateTime birthDate;
  final List<AddressEntity> addresses;

  const UserEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.birthDate,
    required this.addresses,
  });

  UserEntity copyWith({
    String? id,
    String? firstName,
    String? lastName,
    DateTime? birthDate,
    List<AddressEntity>? addresses,
  }) {
    return UserEntity(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      birthDate: birthDate ?? this.birthDate,
      addresses: addresses ?? this.addresses,
    );
  }

  @override
  List<Object?> get props => [id, firstName, lastName, birthDate, addresses];
}
