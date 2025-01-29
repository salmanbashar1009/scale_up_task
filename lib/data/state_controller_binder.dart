import 'package:get/get.dart';
import 'package:scale_up_task/state_controllers/home_screen_controller.dart';
import 'package:scale_up_task/state_controllers/post_screen_controller.dart';


class StateControllerBinder extends Bindings{
  @override
  void dependencies() {
    Get.put(HomeScreenController());
    Get.put(PostScreenController());
  }
}