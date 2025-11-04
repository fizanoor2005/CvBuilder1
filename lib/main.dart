import 'package:flutter/material.dart';
import 'package:flutter_application_1/view/showscreen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(1920, 1080),
      child: MaterialApp(
        home: Showscreen(),
        debugShowCheckedModeBanner:false,
      ),
    );
  }
}
