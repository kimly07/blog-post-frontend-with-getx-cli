import 'dart:developer';

import 'package:front_end_blog_post/app/data/secure_storage/secure_storage.dart';
import 'package:get/get.dart' hide Response;
import 'package:dio/dio.dart';

class ApiProvider extends GetxService {
  Dio? dio;
  final secureStorage = SecureStorage();
  @override
  void onInit() {
    initializedDio();
    super.onInit();
  }

  void initializedDio() async {
    dio = Dio(
      BaseOptions(
        baseUrl: "http://10.0.2.2:8000/api/",
        followRedirects: false,
        validateStatus: (status) {
          return status! < 500;
        },
        connectTimeout: Duration(seconds: 5),
        receiveTimeout: Duration(seconds: 3),
        responseType: ResponseType.json,
      ),
    );
    dio?.interceptors.add(
      InterceptorsWrapper(
        onRequest: (option, handler) async {
          String? token = await secureStorage.getAccessToken();
          if (token != null) {
            option.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(option);
        },
        onError: (DioError e, handler) {
          log(' ---------------- onError ------------------');
          return handler.next(e);
        },
      ),
    );
  }

  Future<Response?> fetchBlogPost() async {
    try {
      final res = await dio?.get('posts');
      if (res?.statusCode == 200) {
        log('============blog posts: $res ');
        log('============blog posts: ${res?.statusCode} ');
      } else {
        log('===============error blog post: $res');
        log('===============error blog post: ${res?.statusCode}');
      }
      return res;
    } catch (e) {
      log('Error to fetch ${e.toString()}');
      return throw Exception('Error to fetch blog posts');
    }
  }
}
