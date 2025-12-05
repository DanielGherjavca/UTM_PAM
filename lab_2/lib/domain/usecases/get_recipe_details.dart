import 'package:lab_2/domain/entities/recipe_details.dart';
import 'package:lab_2/domain/repositories/recipe_repository.dart';

class GetRecipeDetails {
  GetRecipeDetails(this.repository);

  final RecipeRepository repository;

  Future<RecipeDetails> call() {
    return repository.getRecipeDetails();
  }
}
