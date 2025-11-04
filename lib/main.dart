import 'package:api_implementation/screen/image_picker_screen.dart';
import 'package:api_implementation/screen/product_screen.dart';
import 'package:api_implementation/screen/user_post_screen.dart';
import 'package:api_implementation/screen/users_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // home: ProductScreen(),
      // home: UserPostScreen(),
      // home: UsersScreen(),
      home: ImagePickerScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
