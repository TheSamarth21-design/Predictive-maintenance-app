import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import 'api_constants.dart';

final _logger = Logger(printer: PrettyPrinter(methodCount: 0));

/// Singleton Dio client configured for the CastCare API.
class DioClient {
  DioClient._();

  static final Dio _dioInstance = _createDio();
  factory DioClient() => DioClient._();

  Dio get dio => _dioInstance;

  static Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 8),
        receiveTimeout: const Duration(minutes: 5),
        sendTimeout: const Duration(minutes: 5),
        headers: {
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.add(_LoggingInterceptor());
    return dio;
  }
}

/// Logs requests and responses for debugging.
class _LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _logger.d('→ ${options.method} ${options.uri}');
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _logger.d('← ${response.statusCode} ${response.requestOptions.uri}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _logger.e(
      '✖ ${err.requestOptions.method} ${err.requestOptions.uri}',
      error: err.message,
    );
    handler.next(err);
  }
}
