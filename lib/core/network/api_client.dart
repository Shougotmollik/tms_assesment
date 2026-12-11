import 'package:dio/dio.dart';
import 'package:ten_ms_assessment/core/network/api_endpoint.dart';

// http client
class ApiClient {
  ApiClient({
    Dio? dio,
    String baseUrl = ApiEndpoint.baseUrl,
    HttpClientAdapter? adapter,
  }) : _dio = dio ?? Dio(BaseOptions(baseUrl: baseUrl)) {
    if (adapter != null) _dio.httpClientAdapter = adapter;
  }

  final Dio _dio;

  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      path,
      queryParameters: queryParameters,
    );
    return response.data ?? const <String, dynamic>{};
  }

  Future<Map<String, dynamic>> post(
    String path, {
    Object? data,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(path, data: data);
    return response.data ?? const <String, dynamic>{};
  }

  Future<Map<String, dynamic>> put(
    String path, {
    Object? data,
  }) async {
    final response = await _dio.put<Map<String, dynamic>>(path, data: data);
    return response.data ?? const <String, dynamic>{};
  }

  Future<Map<String, dynamic>> patch(
    String path, {
    Object? data,
  }) async {
    final response = await _dio.patch<Map<String, dynamic>>(path, data: data);
    return response.data ?? const <String, dynamic>{};
  }

  Future<Map<String, dynamic>> delete(
    String path, {
    Object? data,
  }) async {
    final response = await _dio.delete<Map<String, dynamic>>(path, data: data);
    return response.data ?? const <String, dynamic>{};
  }
}
