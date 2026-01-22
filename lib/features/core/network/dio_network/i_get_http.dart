import 'package:desafio_tecnico_bus2/features/core/network/dio_network/return_response.dart';

abstract interface class IGetHttp {
  Future<ReturnResponse<T>> get<T>({
    required String url,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  });
}
