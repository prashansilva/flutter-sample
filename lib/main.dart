import 'package:first_flutter_project/providers/transaction_provider.dart';
import 'package:first_flutter_project/screens/launch_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'configs/size_config.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TransactionProvider())
      ],
      child: MaterialApp(
        builder: (context, child){
          SizeConfig.init(context);
          return child!;
        },
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const LaunchScreen(title: "title"),
      ),
    );
  }
}
