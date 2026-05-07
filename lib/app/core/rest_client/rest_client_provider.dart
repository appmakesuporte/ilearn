import 'package:dio/dio.dart';
import 'package:ilearn/app/core/result/result.dart';
import 'package:ilearn/app/data/services_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'rest_client_provider.g.dart';

class AuthInterceptor extends Interceptor {
  final Ref ref;

  AuthInterceptor({required this.ref});

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final localStorage = ref.read(localStorageServiceProvider);
    final tokenResult = await localStorage.getToken();
    if (tokenResult case Success(value: final userToken)) {
      options.headers['Authorization'] = 'Bearer $userToken';
    }
    handler.next(options);
  }
}

@Riverpod(keepAlive: true)
Dio restClient(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: "backendBaseUrl",
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );

  dio.options.headers['Content-Type'] = 'application/json';
  dio.interceptors.addAll([
    AuthInterceptor(ref: ref),
    LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      error: true,
    ),
  ]);

  return dio;
}
