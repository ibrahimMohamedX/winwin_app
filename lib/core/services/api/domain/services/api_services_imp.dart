import 'dart:convert';
import 'dart:developer';
import 'package:WinWin/core/services/cache/cache_helper.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

import 'package:http/http.dart' as http;
import '../../api_helper.dart';
import '../../api_interceptor.dart';
import 'api_service.dart';

class ApiServicesImp implements ApiServices {
  final Dio _dio;
  late Map<String, dynamic> _headers = {};

  ApiServicesImp(this._dio) {
    _dio.options
      ..baseUrl = EndPoints.BasicUrl
      ..responseType = ResponseType.plain
      ..receiveTimeout = const Duration(minutes: 5)
      ..connectTimeout = const Duration(seconds: 30)
      ..followRedirects = true;
    _dio.interceptors.add(dioLoggerInterceptor);
    _dio.interceptors.add(ApiInterceptor());
  }

  Future<void> setHeaders(bool hasToken) async {
    _headers = {
      "Accept": "application/json",
      "accept-timezone": DateTime.now().timeZoneName,
      "Authorization": hasToken
          ? "Bearer ${(CacheHelper.getAccessToken())}"
          : null,
    };
  }

  @override
  Future delete(
    String path, {
    Map<String, dynamic>? queryParams,
    Map<String, dynamic>? body,
    bool? hasToken,
  }) async {
    try {
      final response = await _dio.delete(
        path,
        queryParameters: queryParams,
        data: body,
        options: Options(headers: _headers),
      );
      return _handleResponseAsJson(response);
    } catch (error) {
      rethrow;
    }
  }

  @override
  Future get(
    String path, {
    Map<String, dynamic>? queryParams,
    bool? hasToken,
  }) async {
    try {
      await setHeaders(hasToken ?? false);

      final response = await _dio.get(
        path,
        queryParameters: queryParams,
        options: Options(headers: _headers),
      );
      return _handleResponseAsJson(response);
    } catch (error) {
      rethrow;
    }
  }

  @override
  Future reqHttp(
    BuildContext? context,
    String path, {
    Map<String, dynamic>? queryParams,
    Map<String, String> body = const {},
    String typeRequest = "POST",
    String? key,
    List<http.MultipartFile> multipartFile = const [],
    bool? hasToken,
  }) async {
    try {
      var headers = {"Accept": "application/json"};
      if (hasToken ?? true) {}
      final mRequest = http.MultipartRequest(typeRequest, Uri.parse(path))
        ..files.addAll(multipartFile)
        ..fields.addAll(body)
        ..headers.addAll(headers);

      final response = await mRequest.send().timeout(
        const Duration(minutes: 1),
      );
      return jsonDecode(await response.stream.transform(utf8.decoder).first);
    } catch (error) {
      rethrow;
    }
  }

  @override
  Future post(
    String path, {
    Map<String, dynamic>? queryParams,
    Map<String, dynamic>? body,
    FormData? formData,
    bool? hasToken,
  }) async {
    try {
      final response = await _dio.post(
        path,
        queryParameters: queryParams,
        data: formData ?? body,
        options: Options(
          headers: _headers,
          contentType: formData != null
              ? 'multipart/form-data'
              : Headers.jsonContentType,
        ),
      );

      return _handleResponseAsJson(response);
    } catch (error) {
      rethrow;
    }
  }

  @override
  Future postFiles(
    BuildContext context,
    String path, {
    Map<String, dynamic>? queryParams,
    Map<String, dynamic>? body,
    String? key,
    FormData? formData,
    bool? hasToken,
  }) async {
    try {
      final response = await _dio.post(
        path,
        queryParameters: queryParams,
        data: formData ?? body,
        options: Options(
          headers: _headers,
          contentType: Headers.jsonContentType,
        ),
        onSendProgress: (sent, total) {
          if (total != -1) {
            // var progress = (sent / total * 100).toStringAsFixed(0);
            // BlocProvider.of<UploadManagerCubit>(context)
            //     .uploadFile(key: key, progress: progress);
          }
        },
        onReceiveProgress: (sent, total) {
          if (total != -1) {
            var progress = (sent / total * 100).toStringAsFixed(0);
            print('Download progress: $progress%');
          }
        },
      );
      return _handleResponseAsJson(response);
    } catch (error) {
      rethrow;
    }
  }

  //* response handler
  dynamic _handleResponseAsJson(Response response) {
    final responseAsJson = response.data.toString().isEmpty
        ? {}
        : jsonDecode(response.data.toString());
    return responseAsJson;
  }

  @override
  Future postList(
    String path, {
    Map<String, String>? queryParams,
    List? body,
    FormData? formData,
    bool? hasToken,
  }) async {
    try {
      final response = await _dio.post(
        path,
        queryParameters: queryParams,
        data: formData ?? body,
        options: Options(
          headers: _headers,
          contentType: Headers.jsonContentType,
        ),
      );
      return _handleResponseAsJson(response);
    } catch (error) {
      rethrow;
    }
  }

  @override
  Future put(
    String path, {
    Map<String, dynamic>? queryParams,
    Map<String, dynamic>? body,
    FormData? formData,
    bool? hasToken,
  }) async {
    try {
      final response = await _dio.put(
        path,
        queryParameters: queryParams,
        data: formData ?? body,
        options: Options(
          headers: _headers,
          contentType: Headers.jsonContentType,
        ),
      );
      return _handleResponseAsJson(response);
    } catch (error) {
      rethrow;
    }
  }

  //* dio logger
  final dioLoggerInterceptor = InterceptorsWrapper(
    onRequest: (RequestOptions options, handler) {
      var data;
      if (options.data.runtimeType.toString() == 'FormData') {
        data = {'fields': options.data?.fields, 'files': options.data?.files};
      } else {
        data = options.data;
      }
      String headers = "";
      options.headers.forEach((key, value) {
        headers += "| $key: $value";
      });
      print(
        "┌------------------------------------------------------------------------------",
      );
      print(
        '''| [DIO] Request: ${options.method} ${options.uri}\n| $data\n| Headers:\n$headers''',
      );
      log(
        "├------------------------------------------------------------------------------",
      );
      handler.next(options);
    },
    onResponse: (Response response, handler) async {
      print(response.data.toString());
      print(
        "└------------------------------------------------------------------------------",
      );
      handler.next(response);
    },
    onError: (DioException error, handler) async {
      print("| [DIO] Error: ${error.error}: ${error.response.toString()}");
      print(
        "└------------------------------------------------------------------------------",
      );
      handler.next(error);
    },
  );
}
