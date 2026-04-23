import 'package:front_end_blog_post/app/data/providers/api_provider.dart';
import 'package:get/get.dart';

class DependencyInjection {
  static void init() {
    Get.put(ApiProvider());
  }
}
