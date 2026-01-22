import 'package:desafio_tecnico_bus2/features/randomUser/presentation/viewmodels/events/get_all_random_events.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/presentation/viewmodels/get_all_random_view_model.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/presentation/views/home_random_user_save_view.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/presentation/widgets/user_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get_it/get_it.dart';

class HomeRandomUserView extends StatefulWidget {
  const HomeRandomUserView({super.key});

  @override
  State<HomeRandomUserView> createState() => _HomeRandomUserViewState();
}

class _HomeRandomUserViewState extends State<HomeRandomUserView>
    with SingleTickerProviderStateMixin {
  final _viewModel = GetIt.I.get<GetAllRandomViewModel>();
  late final Ticker _ticker;
  Duration _lastTick = Duration.zero;

  @override
  void initState() {
    _viewModel.getAllRandomUsers();

    _ticker = Ticker((elapsed) {
      if (elapsed - _lastTick >= const Duration(seconds: 5)) {
        _lastTick = elapsed;
        _viewModel.getAllRandomUsers();
      }
    });

    _ticker.start();
    super.initState();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _viewModel.disponse();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (ctx) => HomeRandomUserSaveView()),
          );
        },
        child: Image.asset('assets/icons/database.png', width: 24, height: 24),
      ),
      appBar: AppBar(title: const Text('Lista de Usuários')),
      body: ValueListenableBuilder(
        valueListenable: _viewModel.state,
        builder: (context, state, _) {
          if (state is LoadingEvent) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is FailureEvent) {
            return Center(
              child: Text(
                "Erro: ${state.error.message}",
                style: const TextStyle(color: Colors.red, fontSize: 17),
              ),
            );
          }
          if (state is SuccessEvent) {
            return ListView.builder(
              shrinkWrap: true,
              itemCount: state.lista.length,
              itemBuilder: (context, index) {
                final user = state.lista[index];

                return UserCard(user: user, isDetailsSave: false);
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
