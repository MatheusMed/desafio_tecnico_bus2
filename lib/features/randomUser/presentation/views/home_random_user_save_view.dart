import 'package:desafio_tecnico_bus2/features/randomUser/presentation/viewmodels/events/get_all_random_events.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/presentation/viewmodels/events/get_all_storage_random_events.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/presentation/viewmodels/get_all_storage_random_view_model.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/presentation/widgets/user_card.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class HomeRandomUserSaveView extends StatefulWidget {
  const HomeRandomUserSaveView({super.key});

  @override
  State<HomeRandomUserSaveView> createState() => _HomeRandomUserSaveViewState();
}

class _HomeRandomUserSaveViewState extends State<HomeRandomUserSaveView> {
  final _viewModel = GetIt.I.get<GetAllStorageRandomViewModel>();

  @override
  void initState() {
    _viewModel.getAllRandomUserSave();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lista de Usuários Salvos')),
      body: ValueListenableBuilder<GetAllStorageRandomEvents>(
        valueListenable: _viewModel.state,
        builder: (context, state, _) {
          if (state is LoadingEvent) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is FailureStorageEvent) {
            return Center(
              child: Text(
                "Erro: ${state.error.message}",
                style: const TextStyle(color: Colors.red, fontSize: 17),
              ),
            );
          }
          if (state is SuccessStorageEvent) {
            return state.lista.isEmpty
                ? Center(
                    child: Text(
                      "Lista vazia",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    itemCount: state.lista.length,
                    itemBuilder: (context, index) {
                      final user = state.lista[index];

                      return UserCard(user: user, isDetailsSave: true);
                    },
                  );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
