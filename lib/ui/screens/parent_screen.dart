import 'package:crystal_navigation_bar/crystal_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scale_up_task/state_controllers/home_screen_controller.dart';

class ParentScreen extends StatelessWidget {
  const ParentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff11161F),
      body: GetBuilder<HomeScreenController>(builder: (controller){
        return Stack(
            children: [
              controller.screens[controller.selectedTab],
              Align(
                alignment: Alignment.bottomCenter,
                child: CrystalNavigationBar(
                  outlineBorderColor: Colors.transparent,
                  backgroundColor: Color(0xFF1C212A).withOpacity(0.5),
                  indicatorColor: Colors.transparent,
                  currentIndex: controller.selectedTab,
                  onTap: controller.handleIndexChanged,
                  items: [
                    CrystalNavigationBarItem(
                        icon: Icons.home_filled,
                        selectedColor: Colors.red,
                        unselectedColor: Colors.grey
                    ),

                    CrystalNavigationBarItem(
                        icon: Icons.desktop_windows_rounded,
                        selectedColor: Colors.red,
                        unselectedColor: Colors.grey
                    ),

                    CrystalNavigationBarItem(
                        icon: Icons.file_download_outlined,
                        selectedColor: Colors.red,
                        unselectedColor: Colors.grey
                    ),

                    CrystalNavigationBarItem(
                        icon: Icons.person_outline_rounded,
                        selectedColor: Colors.red,
                        unselectedColor: Colors.grey
                    ),
                  ],
                ),
              ),
            ]
        );
      }),

    );
  }
}
