import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:dw_barbershop/src/core/rest_client/intercepter/auth_interceptor.dart';

// Endereço da API. Padrão: o PC visto pelo emulador Android.
// Para outro endereço: flutter run --dart-define=API_URL=http://<ip-do-pc>:8080
const _apiUrl = String.fromEnvironment(
  'API_URL',
  defaultValue: 'http://10.0.2.2:8080',
);

final class RestClient extends DioForNative {
  RestClient()
      : super(
          BaseOptions(
            baseUrl: _apiUrl,
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 60),
          ),
        ) {
    interceptors.addAll(
      [
        LogInterceptor(
          request: true,
          responseBody: true,
        ),
        AuthInterceptor(),
      ],
    );
  }

  RestClient get auth {
    options.extra['DIO_AUTH_KEY'] =
        true;
    return this;
  }

  RestClient get unAuth {
    options.extra['DIO_AUTH_KEY'] =
        false;
    return this;
  }
}
