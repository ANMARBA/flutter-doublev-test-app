import 'package:flutter_doublev_test_app/features/user/domain/entities/address_entity.dart';

class AddressModel extends AddressEntity {
  const AddressModel({
    required super.id,
    required super.country,
    required super.state,
    required super.city,
    required super.street,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['id'] as String,
      country: json['country'] as String,
      state: json['state'] as String,
      city: json['city'] as String,
      street: json['street'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'country': country,
        'state': state,
        'city': city,
        'street': street,
      };

  factory AddressModel.fromEntity(AddressEntity entity) {
    return AddressModel(
      id: entity.id,
      country: entity.country,
      state: entity.state,
      city: entity.city,
      street: entity.street,
    );
  }
}
