import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_dependency/core/api_client.dart';
import 'package:flutter_dependency/data/repository.dart';
import 'package:flutter_dependency/domain/use_case.dart';

final getIt = GetIt.instance;

Future<void> setupLocator({bool isMock = false}) async {
  // Асинхронная инициализация (SharedPreferences)
  final prefs = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(prefs);

  // Выбор ApiClient: Mock или Real
  if (isMock) {
    getIt.registerLazySingleton<ApiClient>(() => MockApiClient());
  } else {
    getIt.registerLazySingleton<ApiClient>(() => RealApiClient());
  }

  // Repository и UseCase
  getIt.registerLazySingleton<Repository>(() => Repository(getIt<ApiClient>()));
  getIt.registerLazySingleton<UseCase>(() => UseCase(getIt<Repository>()));
}
