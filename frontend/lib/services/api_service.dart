import 'package:dio/dio.dart';

class ApiService {
  Dio _dio;
  String _baseUrl;
  final String installationId;

  ApiService({
    String baseUrl = 'http://10.0.2.2:8080',
    required this.installationId,
  })  : _baseUrl = baseUrl,
        _dio = _createDio(baseUrl, installationId);

  static Dio _createDio(String baseUrl, String installationId) {
    return Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 4),
        receiveTimeout: const Duration(seconds: 6),
        sendTimeout: const Duration(seconds: 6),
        headers: {
          'Content-Type': 'application/json',
          'X-Installation-Id': installationId,
        },
      ),
    );
  }

  String get baseUrl => _baseUrl;

  void updateBaseUrl(String newUrl) {
    final trimmed = newUrl.trim().replaceAll(RegExp(r'/+$'), '');
    if (trimmed.isEmpty) return;
    _baseUrl = trimmed;
    _dio = _createDio(_baseUrl, installationId);
  }

  Future<bool> checkHealth() async {
    try {
      final res = await _getWithRetry('/api/health', retries: 1);
      return res.statusCode == 200 && res.data?['status'] == 'ok';
    } catch (_) {
      return false;
    }
  }

  Future<Response<dynamic>> _getWithRetry(
    String path, {
    Map<String, dynamic>? queryParameters,
    int retries = 2,
  }) async {
    int attempt = 0;
    while (true) {
      try {
        return await _dio.get(path, queryParameters: queryParameters);
      } on DioException {
        attempt++;
        if (attempt > retries) rethrow;
        await Future<void>.delayed(Duration(milliseconds: 250 * attempt));
      }
    }
  }

  Future<List<dynamic>> getList(String path,
      {Map<String, dynamic>? queryParameters}) async {
    final res = await _getWithRetry(path, queryParameters: queryParameters);
    if (res.data is Map && res.data['data'] is List) {
      return res.data['data'] as List<dynamic>;
    }
    return [];
  }

  Future<Map<String, dynamic>?> post(
      String path, Map<String, dynamic> body) async {
    final res = await _dio.post(path, data: body);
    if (res.data is Map && res.data['data'] is Map<String, dynamic>) {
      return res.data['data'] as Map<String, dynamic>;
    }
    return null;
  }

  Future<Map<String, dynamic>?> put(
      String path, Map<String, dynamic> body) async {
    final res = await _dio.put(path, data: body);
    if (res.data is Map && res.data['data'] is Map<String, dynamic>) {
      return res.data['data'] as Map<String, dynamic>;
    }
    return null;
  }

  Future<bool> delete(String path) async {
    final res = await _dio.delete(path);
    return res.statusCode != null &&
        res.statusCode! >= 200 &&
        res.statusCode! < 300;
  }
}
