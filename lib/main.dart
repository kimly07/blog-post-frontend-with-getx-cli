import 'package:flutter/material.dart';
import 'package:front_end_blog_post/app/data/secure_storage/secure_storage.dart';
import 'package:front_end_blog_post/app/dependency_injection.dart';

import 'package:get/get.dart';

import 'app/routes/app_pages.dart';

void main() async{
  DependencyInjection.init();
  WidgetsFlutterBinding.ensureInitialized();
  final sec = SecureStorage();
  String? token = await sec.getAccessToken();
  String? role = await sec.getRole();
  String initialRoute = AppPages.INITIAL;

  if(token != null) {
    if(role == '1') {
      initialRoute = Routes.USER_INFO;
    } else {
      initialRoute = Routes.HOME;
    }
  }

  runApp(
    GetMaterialApp(
      title: "Application",
      initialRoute: initialRoute,
      getPages: AppPages.routes,
    ),
  );
}
