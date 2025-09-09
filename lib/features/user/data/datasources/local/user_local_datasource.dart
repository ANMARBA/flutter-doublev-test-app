import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_doublev_test_app/injection_container.dart';

abstract class UserLocalDataSource {
  List<Map<String, dynamic>> getUsersRaw();
  Future<void> saveUsersRaw(List<Map<String, dynamic>> users);
}

class UserLocalDataSourceImpl implements UserLocalDataSource {
  static const _key = 'users';
  final _pref = locator<SharedPreferences>();

  @override
  List<Map<String, dynamic>> getUsersRaw() {
    final jsonString = _pref.getString(_key);
    if (jsonString == null) return [];
    final List decoded = json.decode(jsonString);
    return decoded.cast<Map<String, dynamic>>();
  }

  @override
  Future<void> saveUsersRaw(List<Map<String, dynamic>> users) async {
    await _pref.setString(_key, json.encode(users));
  }
}
