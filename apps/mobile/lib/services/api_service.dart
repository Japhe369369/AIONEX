import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: 'https://api.aionex.com/v1')
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @GET('/users/me')
  Future<Map<String, dynamic>> getCurrentUser();

  @POST('/auth/login')
  Future<Map<String, dynamic>> login(
    @Body() Map<String, dynamic> credentials,
  );

  @POST('/auth/register')
  Future<Map<String, dynamic>> register(
    @Body() Map<String, dynamic> userData,
  );

  @GET('/chat/completions')
  Future<Map<String, dynamic>> getChatCompletions(
    @Query('prompt') String prompt,
    @Query('model') String model,
  );

  @POST('/ai/predict')
  Future<Map<String, dynamic>> predict(
    @Body() Map<String, dynamic> data,
  );
}

class ApiService {
  final Dio _dio = Dio();

  ApiService() {
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(seconds: 30);
    
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        options.headers['Authorization'] = 'Bearer YOUR_TOKEN';
        return handler.next(options);
      },
      onResponse: (response, handler) {
        return handler.next(response);
      },
      onError: (DioException e, handler) {
        return handler.next(e);
      },
    ));
  }

  Future<Map<String, dynamic>> post(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: jsonEncode(data),
        options: Options(
          headers: {'Content-Type': 'application/json'},
        ),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception('API Error: ');
    }
  }

  Future<Map<String, dynamic>> get(String endpoint) async {
    try {
      final response = await _dio.get(endpoint);
      return response.data;
    } on DioException catch (e) {
      throw Exception('API Error: ');
    }
  }
}
