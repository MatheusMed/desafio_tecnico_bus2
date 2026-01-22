import 'package:desafio_tecnico_bus2/features/core/database/i_storage.dart';
import 'package:desafio_tecnico_bus2/features/core/database/imp/storage_imp.dart';
import 'package:desafio_tecnico_bus2/features/core/network/dio_network/i_get_http.dart';
import 'package:desafio_tecnico_bus2/features/core/network/dio_network/imp/http_implements.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/data/datasources/i_get_all_random_user_datasource.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/data/datasources/i_get_all_random_user_datasource_cached.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/data/datasources/imp/cached/get_all_random_user_datasource_cached.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/data/datasources/imp/remote/get_all_random_user_datasource.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/data/repositories/get_all_random_user_repository_imp.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/repositories/i_get_all_random_user_repository.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/usecase/i_get_all_random_user_usecase.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/domain/usecase/imp/get_all_random_user_usecase_imp.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/presentation/viewmodels/get_all_random_view_model.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/presentation/viewmodels/get_all_storage_random_view_model.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

class InjectorInstances {
  static Future<void> init() async {
    final inject = GetIt.instance;

    inject.registerLazySingleton<Dio>(() => Dio());
    inject.registerLazySingleton<IGetHttp>(
      () => HttpImplements(inject.get<Dio>()),
    );

    final prefs = await SharedPreferences.getInstance();

    inject.registerLazySingleton<SharedPreferences>(() => prefs);

    inject.registerLazySingleton<IStorage>(() => StorageImp(inject.get()));

    // domain
    inject.registerLazySingleton<IGetAllRandomUserUsecase>(
      () => GetAllRandomUserUsecaseImp(inject.get()),
    );

    //data

    inject.registerLazySingleton<IGetAllRandomUserRepository>(
      () => GetAllRandomUserRepositoryImp(inject.get()),
    );
    inject.registerLazySingleton<IGetAllRandomUserDatasource>(
      () => GetAllRandomUserDatasource(inject.get()),
    );

    inject.registerLazySingleton<IGetAllRandomUserDatasourceCached>(
      () => GetAllRandomUserDatasourceCached(inject.get()),
    );

    // viewModel

    inject.registerLazySingleton<GetAllRandomViewModel>(
      () => GetAllRandomViewModel(inject.get()),
    );
    inject.registerLazySingleton<GetAllStorageRandomViewModel>(
      () => GetAllStorageRandomViewModel(inject.get(), inject.get()),
    );
  }
}
