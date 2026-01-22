import 'package:desafio_tecnico_bus2/features/core/database/i_storage.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/data/datasources/i_get_all_random_user_datasource_cached.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/data/models/user_model.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/user_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/presentation/viewmodels/events/get_all_storage_random_events.dart';
import 'package:flutter/material.dart';

class GetAllStorageRandomViewModel {
  final IGetAllRandomUserDatasourceCached _datasourceCached;
  final IStorage _storage;
  GetAllStorageRandomViewModel(this._datasourceCached, this._storage);

  final state = ValueNotifier<GetAllStorageRandomEvents>(InitialEvent());

  Future<void> getAllRandomUserSave() async {
    final result = await _datasourceCached();

    return result.fold(
      (success) async {
        state.value = SuccessStorageEvent(List.from(success));
      },
      (failure) async {
        state.value = FailureStorageEvent(failure);
      },
    );
  }

  Future<void> salvarRandomUser({
    required String key,
    required UserEntity value,
  }) async {
    await _storage.save(key, value.toMap());
    await getAllRandomUserSave();
  }

  Future<void> removerItem({required int id}) async {
    await _storage.removeItem('users', (item) => item['localId'] == id);

    final current = state.value;

    if (current is SuccessStorageEvent) {
      final novaLista = List<UserEntity>.from(current.lista);
      novaLista.removeWhere((u) => u.localId == id);
      state.value = SuccessStorageEvent(novaLista);
    }
  }

  void disponse() {
    state.dispose();
  }
}
