
import 'dart:convert';

import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;

class PostScreenController extends GetxController {
  List posts = []; // Holds posts
  bool isLoading = true;
  late Box postBox; // Hive Box

  @override
  void onInit() {
    postBox = Hive.box('postBox');
    fetchPosts();
    super.onInit();
  }

  Future<void> fetchPosts() async {
    try {
      isLoading = true;
      update();

      // Fetch data from the API
      final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));

      if (response.statusCode == 200) {
        posts = json.decode(response.body);

        // Cache the data in Hive
        postBox.put('posts', posts);
      } else {
        throw Exception("Failed to fetch posts");
      }
    } catch (e) {
      // Fetch from Hive if offline
      posts = postBox.get('posts', defaultValue: []);
    } finally {
      isLoading = false;
      update();
    }
  }
}
