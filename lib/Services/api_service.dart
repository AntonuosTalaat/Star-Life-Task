import 'package:dio/dio.dart';

class ApiService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://ta7t-bety.vercel.app/api/v1',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  static Future<String> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: {
          'email': email,
          'password': password,
        },
      );

      print('Response: ${response.data}');
      print('Response type: ${response.data.runtimeType}');

      // تحقق من نوع الـ response
      if (response.data is Map<String, dynamic>) {
        final data = response.data as Map<String, dynamic>;

        // جرب مفاتيح مختلفة للـ token
        if (data.containsKey('token')) {
          return data['token'].toString();
        } else if (data.containsKey('access_token')) {
          return data['access_token'].toString();
        } else if (data.containsKey('data') && data['data'] is Map) {
          final nestedData = data['data'] as Map<String, dynamic>;
          if (nestedData.containsKey('token')) {
            return nestedData['token'].toString();
          } else if (nestedData.containsKey('access_token')) {
            return nestedData['access_token'].toString();
          }
        }

        throw Exception('Token not found in response');
      } else {
        throw Exception('Invalid response format');
      }

    } on DioException catch (e) {
      print('DioException: ${e.response?.data}');

      if (e.response != null) {
        final errorData = e.response?.data;

        if (errorData is Map<String, dynamic>) {
          final errorMessage = errorData['message']
              ?? errorData['error']
              ?? errorData['msg']
              ?? 'Login failed';
          throw Exception(errorMessage);
        } else if (errorData is String) {
          throw Exception(errorData);
        } else {
          throw Exception('Login failed');
        }
      } else {
        throw Exception('No internet connection');
      }
    } catch (e) {
      print('Unexpected error: $e');
      throw Exception('Error: $e');
    }
  }
}