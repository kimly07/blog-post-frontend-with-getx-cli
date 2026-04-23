import 'package:flutter/material.dart';
import 'package:front_end_blog_post/app/constants/custom_elevated_btn.dart';
import 'package:front_end_blog_post/app/constants/custom_text.dart';
import 'package:front_end_blog_post/app/constants/custom_textfield.dart';

import 'package:get/get.dart';

import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  LoginView({super.key});

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                CustomText(text: 'Login', textSize: 30),
                CustomTextField(
                  controller: controller.emailController,
                  hintText: 'Enter your email',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                CustomTextField(
                  controller: controller.passwordController,
                  hintText: 'Enter your password',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 30),
                Obx(
                  () => controller.isLoading.value
                      ? CircularProgressIndicator()
                      : CustomElevatedBtn(
                          width: double.infinity,
                          height: 40,
                          isLoading: controller.isLoading,
                          text: 'Login',
                          onPressed: () {
                            controller.login(controller.emailController.text, controller.passwordController.text);
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
