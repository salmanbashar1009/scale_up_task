import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:scale_up_task/my_app.dart';

void main() async{

  WidgetsFlutterBinding.ensureInitialized(); // Ensure Flutter is initialized

  await Hive.initFlutter(); // Initialize Hive
  await Hive.openBox('postBox'); // Open the box before accessing it

  runApp(const MyApp());
}






