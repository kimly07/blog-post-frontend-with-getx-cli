import 'package:dio/dio.dart';
import 'package:front_end_blog_post/app/data/providers/api_provider.dart';
import 'package:front_end_blog_post/app/data/secure_storage/secure_storage.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  Dio? dio;
  final secureStorage = SecureStorage();
  @override
  void onInit() {
    dio = Get.find<ApiProvider>().dio;
    super.onInit();
  }

  Future<void> logOut() async{
    dio?.post('logout');
    secureStorage.deleteToken();
    Get.offAllNamed('/login');
  }
}
