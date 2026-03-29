import 'package:first_flutter_project/screens/launch_screen.dart';
import 'package:flutter/material.dart';

import 'configs/size_config.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      builder: (context, child){
        SizeConfig.init(context);
        return child!;
      },
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LaunchScreen(title: "title"),
    );
  }
}
