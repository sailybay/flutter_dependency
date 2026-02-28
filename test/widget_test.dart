import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';

import 'package:flutter_dependency/core/api_client.dart';
import 'package:flutter_dependency/data/repository.dart';
import 'package:flutter_dependency/domain/use_case.dart';
import 'package:flutter_dependency/ui/home_page.dart';

class FakeApiClient implements ApiClient {
  @override
  Future<String> fetchData() async => 'Fake data for widget test';
}

void main() {
  setUp(() async {
    // Сбрасываем все зависимости перед каждым тестом
    final getIt = GetIt.instance;
    await getIt.reset();

    // Регистрируем Mock / Fake зависимости
    getIt.registerLazySingleton<ApiClient>(() => FakeApiClient());
    getIt.registerLazySingleton<Repository>(
      () => Repository(getIt<ApiClient>()),
    );
    getIt.registerLazySingleton<UseCase>(() => UseCase(getIt<Repository>()));
  });

  testWidgets('HomePage displays data from UseCase via MockApiClient', (
    WidgetTester tester,
  ) async {
    final useCase = GetIt.instance<UseCase>();

    // Запускаем HomePage с зависимостью UseCase
    await tester.pumpWidget(MaterialApp(home: HomePage(useCase: useCase)));

    // Пока Future выполняется, должен быть CircularProgressIndicator
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Ждем завершения Future
    await tester.pumpAndSettle();

    // После выполнения Future на экране должен появиться текст из FakeApiClient
    expect(find.text('Результат: Fake data for widget test'), findsOneWidget);
  });
}
