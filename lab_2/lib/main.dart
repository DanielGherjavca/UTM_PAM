import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lab_2/app.dart';
import 'package:lab_2/data/recipe_repository.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    RepositoryProvider(
      create: (_) => RecipeRepository(),
      child: const RecipeGreetingApp(),
    ),
  );
}
