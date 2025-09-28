import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scale_up_task/state_controllers/post_screen_controller.dart';

class PostScreen extends StatelessWidget {
  final PostScreenController postController = Get.put(PostScreenController());

   PostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff11161F),
      appBar: AppBar(
        toolbarHeight: 45,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        title: Text('Offline Posts',style: TextStyle(color: Colors.white),),
      ),
      body: GetBuilder<PostScreenController>(
        builder: (controller) {
          if (controller.isLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (controller.posts.isEmpty) {
            return Center(child: Text('No data available.',style: TextStyle(color: Colors.white),));
          } else {
            return ListView.builder(
              itemCount: controller.posts.length,
              itemBuilder: (context, index) {
                final post = controller.posts[index];
                return ListTile(
                  title: Text(post['title'],style: TextStyle(color: Colors.white),),
                  subtitle: Text(post['body'],style: TextStyle(color: Colors.white),),
                );
              },
            );
          }
        },
      ),
    );
  }
}