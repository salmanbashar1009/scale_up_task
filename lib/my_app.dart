import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scale_up_task/data/state_controller_binder.dart';
import 'package:scale_up_task/ui/screens/parent_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding: StateControllerBinder(),
      home:ParentScreen()
    );
  }
}