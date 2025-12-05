import 'package:lab_2/domain/entities/recipe_feed.dart';
import 'package:lab_2/domain/repositories/recipe_repository.dart';

class GetRecipeFeed {
  GetRecipeFeed(this.repository);

  final RecipeRepository repository;

  Future<RecipeFeed> call() {
    return repository.getFeed();
  }
}
