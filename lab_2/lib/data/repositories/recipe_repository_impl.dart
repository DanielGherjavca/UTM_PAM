import 'package:lab_2/data/datasources/remote_recipe_data_source.dart';
import 'package:lab_2/domain/entities/recipe_details.dart';
import 'package:lab_2/domain/entities/recipe_feed.dart';
import 'package:lab_2/domain/repositories/recipe_repository.dart';

class RecipeRepositoryImpl implements RecipeRepository {
  RecipeRepositoryImpl({required RecipeRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final RecipeRemoteDataSource _remoteDataSource;

  @override
  Future<RecipeFeed> getFeed() async {
    final feed = await _remoteDataSource.fetchFeed();
    return feed.toDomain();
  }

  @override
  Future<RecipeDetails> getRecipeDetails() async {
    final details = await _remoteDataSource.fetchDetails();
    return details.toDomain(procedureSteps: _defaultProcedureSteps);
  }
}

const _defaultProcedureSteps = [
  'Toast the buns until lightly crisp on both sides.',
  'Season the chicken, then grill it for 6 minutes per side.',
  'Assemble the burger with sauce, veggies, and fries on the side.',
];
