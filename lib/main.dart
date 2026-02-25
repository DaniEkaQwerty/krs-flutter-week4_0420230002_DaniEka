import 'package:flutter/material.dart';
import 'package:krs_app/screens/addCourse_screen.dart';
import 'package:krs_app/screens/home_screen.dart';
import 'package:krs_app/screens/login_screen.dart';

void main(List<String> args) {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
      // home: AddCourseScreen(),
      // home: HomeScreen()
    );
  }
}
