import 'package:flutter/material.dart';

import 'package:lab_2/screens/detail/detail_page.dart';
import 'package:lab_2/screens/greeting/greeting_screen.dart';

class RecipeGreetingApp extends StatelessWidget {
  const RecipeGreetingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipe Greeting',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFDFDFD),
      ),
      home: const GreetingScreen(),
      routes: {DetailPage.routeName: (_) => const DetailPage()},
    );
  }
}
