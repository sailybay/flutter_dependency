import 'package:flutter_dependency/core/api_client.dart';

class Repository {
  final ApiClient apiClient;

  Repository(this.apiClient);

  Future<String> getData() async {
    return await apiClient.fetchData();
  }
}
