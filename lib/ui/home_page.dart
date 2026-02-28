import 'package:flutter/material.dart';
import 'package:flutter_dependency/domain/use_case.dart';

class HomePage extends StatelessWidget {
  final UseCase useCase;

  const HomePage({super.key, required this.useCase});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('GetIt Mini Project')),
      body: Center(
        child: FutureBuilder<String>(
          future: useCase.execute(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text('Ошибка: ${snapshot.error}');
            } else {
              return Text('Результат: ${snapshot.data}');
            }
          },
        ),
      ),
    );
  }
}
