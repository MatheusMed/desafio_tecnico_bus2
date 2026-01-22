import 'package:desafio_tecnico_bus2/features/randomUser/data/datasources/i_get_all_random_user_datasource.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/entities/user_entity.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/presentation/viewmodels/events/get_all_random_events.dart';
import 'package:flutter/widgets.dart';

class GetAllRandomViewModel {
  final IGetAllRandomUserDatasource _datasource;

  GetAllRandomViewModel(this._datasource);

  final state = ValueNotifier<GetAllRandomEvents>(InitialEvent());

  final List<UserEntity> _users = [];

  Future<void> getAllRandomUsers() async {
    if (_users.isEmpty) {
      state.value = LoadingEvent();
    }

    final result = await _datasource();

    return result.fold(
      (success) async {
        _users.addAll(success);
        state.value = SuccessEvent(List.unmodifiable(_users));
      },
      (failure) async {
        if (_users.isEmpty) {
          state.value = FailureEvent(failure);
        }
      },
    );
  }

  void disponse() {
    state.dispose();
  }
}
