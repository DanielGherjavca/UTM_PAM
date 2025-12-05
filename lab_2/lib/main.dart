import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import 'package:lab_2/app.dart';
import 'package:lab_2/data/datasources/remote_recipe_data_source.dart';
import 'package:lab_2/data/repositories/recipe_repository_impl.dart';
import 'package:lab_2/domain/repositories/recipe_repository.dart';
import 'package:lab_2/domain/usecases/get_recipe_details.dart';
import 'package:lab_2/domain/usecases/get_recipe_feed.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final remoteDataSource =
      RecipeRemoteDataSourceImpl(client: http.Client());
  final RecipeRepository repository = RecipeRepositoryImpl(
    remoteDataSource: remoteDataSource,
  );

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<RecipeRepository>.value(value: repository),
        RepositoryProvider<GetRecipeFeed>(
          create: (_) => GetRecipeFeed(repository),
        ),
        RepositoryProvider<GetRecipeDetails>(
          create: (_) => GetRecipeDetails(repository),
        ),
      ],
      child: const RecipeGreetingApp(),
    ),
  );
}
