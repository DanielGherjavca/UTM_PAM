import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lab_2/domain/entities/featured_recipe.dart';
import 'package:lab_2/domain/usecases/get_recipe_details.dart';
import 'package:lab_2/domain/usecases/get_recipe_feed.dart';
import 'package:lab_2/presentation/bloc/recipe/recipe_bloc.dart';
import 'package:lab_2/presentation/bloc/recipe_detail/recipe_detail_cubit.dart';
import 'package:lab_2/presentation/screens/detail/detail_page.dart';
import 'package:lab_2/presentation/screens/greeting/greeting_screen.dart';

class RecipeGreetingApp extends StatelessWidget {
  const RecipeGreetingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RecipeBloc(
        getRecipeFeed: context.read<GetRecipeFeed>(),
      )..add(const RecipeRequested()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Recipe Greeting',
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFFFDFDFD),
        ),
        home: const GreetingScreen(),
        onGenerateRoute: (settings) {
          if (settings.name == DetailPage.routeName) {
            final preview = settings.arguments is FeaturedRecipe
                ? settings.arguments as FeaturedRecipe
                : null;

            return MaterialPageRoute(
              settings: settings,
              builder: (context) => BlocProvider(
                create: (_) => RecipeDetailCubit(
                  getRecipeDetails: context.read<GetRecipeDetails>(),
                  previewRecipe: preview,
                )..load(),
                child: DetailPage(preview: preview),
              ),
            );
          }
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const GreetingScreen(),
          );
        },
      ),
    );
  }
}
