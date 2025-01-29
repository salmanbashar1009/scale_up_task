import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:scale_up_task/ui/screens/download_screen.dart';
import 'package:scale_up_task/ui/screens/home_screen.dart';
import 'package:scale_up_task/ui/screens/post_screen.dart';
import 'package:scale_up_task/ui/screens/user_profile.dart';
class HomeScreenController extends GetxController{

 List<Widget> screens = [
   HomeScreen(),
   PostScreen(),
   DownloadScreen(),
   UserProfile()
 ];

  var _selectedTab = 0;
  get selectedTab => _selectedTab;

  void handleIndexChanged(int index) {
    _selectedTab = index;
    update();
  }
}