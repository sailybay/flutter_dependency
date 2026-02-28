import 'package:flutter/material.dart';
import 'service/service_locator.dart';
import 'ui/home_page.dart';
import 'domain/use_case.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Используем Mock в debug, Real в release
  const bool isMock = !bool.fromEnvironment('dart.vm.product');
  await setupLocator(isMock: isMock);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  final UseCase useCase = getIt<UseCase>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter GetIt Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(useCase: useCase),
    );
  }
}
