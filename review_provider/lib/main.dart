import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:review_provider/viewmodels/data_provider.dart';
import 'package:review_provider/views/home_page.dart';

void main() {
  runApp(ChangeNotifierProvider(create: (_) => DataProvider(), child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}