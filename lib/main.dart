import 'package:desafio_tecnico_bus2/features/core/shared/injector_instances.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/presentation/views/home_random_user_view.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await InjectorInstances.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: HomeRandomUserView());
  }
}
