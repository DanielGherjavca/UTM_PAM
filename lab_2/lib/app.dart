import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lab_2/bloc/recipe/recipe_bloc.dart';
import 'package:lab_2/data/recipe_repository.dart';
import 'package:lab_2/screens/detail/detail_page.dart';
import 'package:lab_2/screens/greeting/greeting_screen.dart';

class RecipeGreetingApp extends StatelessWidget {
  const RecipeGreetingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RecipeBloc(
        repository: context.read<RecipeRepository>(),
      )..add(const RecipeRequested()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Recipe Greeting',
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFFFDFDFD),
        ),
        home: const GreetingScreen(),
        routes: {DetailPage.routeName: (_) => const DetailPage()},
      ),
    );
  }
}
