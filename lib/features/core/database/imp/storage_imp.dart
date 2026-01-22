import 'dart:convert';
import 'dart:developer';

import 'package:desafio_tecnico_bus2/features/core/database/i_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageImp implements IStorage {
  final SharedPreferences _prefs;

  StorageImp(this._prefs);

  static const String _counterKey = 'last_id';

  Future<int> _nextId() async {
    final lastId = _prefs.getInt(_counterKey) ?? 0;

    final newId = lastId + 1;
    log(newId.toString());
    await _prefs.setInt(_counterKey, newId);
    return newId;
  }

  @override
  Future<void> save<T>(String key, T value) async {
    final jsonString = _prefs.getString(key);

    List<dynamic> list = [];

    if (jsonString != null) {
      list = jsonDecode(jsonString);
    }

    if (value is Map<String, dynamic>) {
      if (value['localId'] == null) {
        final id = await _nextId();

        value['localId'] = id;
      }

      list.add(value);
    } else {
      list.add(value);
    }

    final encoded = jsonEncode(list);

    log(encoded.toString());
    await _prefs.setString(key, encoded);
  }

  @override
  T? read<T>(String key) {
    final jsonString = _prefs.getString(key);
    if (jsonString == null) return null;

    return jsonDecode(jsonString) as T;
  }

  @override
  Future<void> remove(String key) async {
    await _prefs.remove(key);
  }

  @override
  Future<void> removeItem(String key, bool Function(dynamic) item) async {
    final jsonString = _prefs.getString(key);
    if (jsonString == null) return;

    final list = jsonDecode(jsonString) as List;
    list.removeWhere(item);

    await _prefs.setString(key, jsonEncode(list));
  }
}
