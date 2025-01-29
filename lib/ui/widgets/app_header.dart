import 'package:flutter/material.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({
    super.key, required this.userName,
  });

  final String userName;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Color(0xff11161F),
      elevation: 0,
      toolbarHeight: 80,
      leadingWidth: 0,
      titleSpacing: 0,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Hello $userName",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 4),
              Text(
                "Let's watch today",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          CircleAvatar(
            radius: 25,
            backgroundImage: AssetImage("assets/images/bashar.png"),
          )
        ],
      ),
    );
  }
}
