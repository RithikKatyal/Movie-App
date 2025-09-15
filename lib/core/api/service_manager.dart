import 'dart:collection';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class ServiceManager {
  static ServiceManager? _serviceManager;

  late Dio _dioClient;

  // App BaseUrl
  String? _baseUrl;

  //Is Debug Mode
  late bool _isDebug;

  late bool _logApiFailure;
  late bool _logApiCallWithBasicData;

  // ignore: prefer_final_fields
  HashMap<String, String> _defaultHeaders = HashMap();

  set baseUrl(String url){
    _baseUrl = url;
  }
  String? get base => _baseUrl;

  static void init(
      {required String? baseUrl,
        required bool? isDebug,
        bool logApiFailure = false,
        bool logApiCallWithBasicData = false,
        HashMap<String, String>? defaultHeaders}) {
    _serviceManager ??= ServiceManager._instance(
        baseUrl: baseUrl,
        isDebug: isDebug ?? false,
        logApiCallWithBasicData: logApiCallWithBasicData,
        logApiFailure: logApiFailure,
        defaultHeaders: defaultHeaders);
  }

  ServiceManager._instance(
      {required String? baseUrl,
        bool isDebug = false,
        bool logApiFailure = false,
        bool logApiCallWithBasicData = false,
        HashMap<String, String>? defaultHeaders}) {
    _baseUrl = baseUrl;
    _isDebug = isDebug;
    _logApiFailure = logApiFailure;
    _logApiCallWithBasicData = logApiCallWithBasicData;
    if (defaultHeaders != null && defaultHeaders.isNotEmpty) {
      _defaultHeaders.addAll(defaultHeaders);
    }
  }

  static ServiceManager get() {
    if (_serviceManager == null) {
      throw Exception('Method not initialised');
    }
    return _serviceManager!;
  }


  Dio getDioClient({
    String? baseUrl,
    HashMap<String, String>? moreHeaders,
  }) {
    final dio = Dio();

    var hashMap = HashMap<String, String>();
    hashMap['Content-Type'] = 'application/x-www-form-urlencoded;';
    hashMap['Accept'] = 'application/json;';

    dio
      ..options.baseUrl = _baseUrl ?? ''
      ..options.headers.addAll(hashMap);
    if (baseUrl != null && baseUrl.trim().isNotEmpty) {
      dio.options.baseUrl = baseUrl.trim();
    }
    if (_defaultHeaders.isNotEmpty) {
      dio.options.headers.addAll(_defaultHeaders);
    }
    if (moreHeaders != null && moreHeaders.isNotEmpty) {
      dio.options.headers.addAll(moreHeaders);
    }

    if (_isDebug) {
      dio.interceptors.add(LogInterceptor(
        request: true,
        responseBody: true,
        requestBody: true,
        requestHeader: true,
      ));
      // Uncomment the below code if working below Android 8
      // (dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
      //     (client) {
      //   //create a SecurityContext that doesn't trust the OS's certificates:
      //       client.badCertificateCallback =
      //           (X509Certificate cert, String host, int port) => true;
      //   return client;
      // };
    }

    int maxRetries = 3;

    dio.interceptors.add(
      InterceptorsWrapper(
        onError: (DioException e, handler) async {
          final requestOptions = e.requestOptions;
          int retryCount = requestOptions.extra['retry'] ?? 0;

          // Only retry for connection errors
          if (e.type == DioExceptionType.connectionError && retryCount < maxRetries) {
            retryCount++;
            requestOptions.extra['retry'] = retryCount;

            // Exponential backoff: 2, 4, 6 seconds
            await Future.delayed(Duration(seconds: 2 * retryCount));

            try {
              // Retry the request using the same Dio instance
              final response = await dio.fetch(requestOptions);
              return handler.resolve(response); // success, exit
            } catch (_) {
              // Retry again if not reached maxRetries
              return dio.fetch(requestOptions)
                  .then((r) => handler.resolve(r))
                  .catchError((err) => handler.next(err as DioException));
            }
          }

          // Max retries reached or non-connection error
          handler.next(e);
        },
      ),
    );


    _dioClient = dio;
    return dio;
  }

  // This provide provision to handle the rejected connection request.
  // Setting it false i.e we don't want to continue for rejected connection.
  bool _callBack(X509Certificate cert, String host, int port) {
    return false;
  }
}
