import 'package:flutter_dependency/data/repository.dart';

class UseCase {
  final Repository repository;

  UseCase(this.repository);

  Future<String> execute() async {
    return await repository.getData();
  }
}
