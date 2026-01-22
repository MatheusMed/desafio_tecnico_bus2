import 'package:desafio_tecnico_bus2/features/core/network/dio_network/i_get_http.dart';
import 'package:desafio_tecnico_bus2/features/core/network/dio_network/return_response.dart';
import 'package:dio/dio.dart';

class HttpImplements implements IGetHttp {
  final Dio _dio;
  HttpImplements(this._dio);
  @override
  Future<ReturnResponse<T>> get<T>({
    required String url,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.get(
        url,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );

      return ReturnResponse<T>(
        data: response.data,
        statusCode: response.statusCode ?? 0,
        headers: response.headers.map,
        success: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        return ReturnResponse<T>(
          data: null,
          statusCode: 408,
          message: "Tempo limite excedido",
          success: false,
        );
      }

      return ReturnResponse<T>(
        data: null,
        statusCode: e.response?.statusCode ?? 500,
        headers: e.response?.headers.map,
        message: e.response?.data?.toString() ?? e.message,
        success: false,
      );
    } catch (e) {
      return ReturnResponse<T>(
        data: null,
        statusCode: 500,
        message: e.toString(),
        success: false,
      );
    }
  }
}
