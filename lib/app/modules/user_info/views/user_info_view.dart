import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/user_info_controller.dart';

class UserInfoView extends GetView<UserInfoController> {
  const UserInfoView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          controller.logOut();
        }, icon: Icon(Icons.logout)),
        title: const Text('UserInfoView'),
        centerTitle: true,
      ),
      body: Obx(() {
        final userInfo = controller.userList;

        return Padding(padding: EdgeInsets.all(20),
        child: ListView.builder(
            itemCount: userInfo.length,
            itemBuilder: (context, index){
            final user = userInfo[index];
            return Column(
              children: [
                Text("${user.name}")
              ],
            );
        }),
        );
      })
    );
  }
}
