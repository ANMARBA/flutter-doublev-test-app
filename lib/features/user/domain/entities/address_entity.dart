import 'package:equatable/equatable.dart';

class AddressEntity extends Equatable {
  final String id;
  final String country;
  final String state;
  final String city;
  final String street;

  const AddressEntity({
    required this.id,
    required this.country,
    required this.state,
    required this.city,
    required this.street,
  });

  @override
  List<Object?> get props => [id, country, state, city, street];
}
