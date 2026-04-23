import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:front_end_blog_post/app/data/models/UserInfModel.dart';
import 'package:front_end_blog_post/app/data/providers/api_provider.dart';
import 'package:front_end_blog_post/app/data/secure_storage/secure_storage.dart';
import 'package:get/get.dart';

class UserInfoController extends GetxController {
  final apiProvider = Get.find<ApiProvider>();
  RxList<UserInfModel> userList = RxList<UserInfModel>();
  var isLoading = false.obs;
  final secureStorage = SecureStorage();
  Dio? dio;
  @override
  void onInit() {
    dio = Get.find<ApiProvider>().dio;
    getUserInfo();
    super.onInit();
  }

  void getUserInfo() async{
    try {
      isLoading.value = true;
      final res = await dio?.get('admin/users');
      if(res?.statusCode==200) {
        List data = res?.data;
        userList.value = data.map((e) => UserInfModel.fromJson(e)).toList();
      }
      log('===============sdfs ${res?.statusCode}');
    } catch (e) {
      throw Exception('Error to get user info controller ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }
  Future<void> logOut() async{
    dio?.post('logout');
    secureStorage.deleteToken();
    Get.offAllNamed('/login');
  }
}
