abstract class ApiClient {
  Future<String> fetchData();
}

class RealApiClient implements ApiClient {
  @override
  Future<String> fetchData() async {
    await Future.delayed(Duration(seconds: 1));
    return "Данные с реального сервера";
  }
}

class MockApiClient implements ApiClient {
  @override
  Future<String> fetchData() async {
    await Future.delayed(Duration(milliseconds: 100));
    return "Тестовые данные (Mock)";
  }
}
