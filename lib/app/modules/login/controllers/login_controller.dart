import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:front_end_blog_post/app/data/models/UserInfModel.dart';
import 'package:front_end_blog_post/app/data/providers/api_provider.dart';
import 'package:front_end_blog_post/app/data/secure_storage/secure_storage.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  Rxn<UserInfModel> userInfo = Rxn<UserInfModel>();
  var isLoading = false.obs;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final ApiProvider apiProvider = Get.find<ApiProvider>();
  final secureStorage = SecureStorage();

  Dio? dio;

  @override
  void onInit() {
    dio = Get.find<ApiProvider>().dio;
    super.onInit();
  }

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      final response = await dio?.post(
        'logins',
        data: {'email': email, 'password': password},
      );
      if (response?.statusCode == 200) {
        final userData = response?.data['user'];
        final String token = response?.data['token'];
        final String role = userData['role'];
        final name = userData['name'];
        final email = userData['email'];
        await secureStorage.saveToken(token, '');
        await secureStorage.saveRole(role);
        log('================$role');
        log('-----------------save token: $token');
        final userInfo = UserInfModel.fromJson(response?.data['user']);
        // log('======${userInfo.}');
        if (role == '1') {
          Get.offAllNamed('/user-info');
        } else {
          Get.offAllNamed('/home');
        }
      }
    } catch (e) {
      Get.snackbar(
        "Login Failed",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      throw Exception('error to login in controller ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
