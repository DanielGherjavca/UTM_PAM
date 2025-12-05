import 'package:lab_2/domain/entities/recipe_details.dart';
import 'package:lab_2/domain/entities/recipe_feed.dart';

abstract class RecipeRepository {
  Future<RecipeFeed> getFeed();
  Future<RecipeDetails> getRecipeDetails();
}
