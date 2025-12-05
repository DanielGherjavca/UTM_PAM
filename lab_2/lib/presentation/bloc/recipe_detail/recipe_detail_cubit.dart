import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:lab_2/domain/entities/featured_recipe.dart';
import 'package:lab_2/domain/entities/recipe_details.dart';
import 'package:lab_2/domain/usecases/get_recipe_details.dart';

part 'recipe_detail_state.dart';

class RecipeDetailCubit extends Cubit<RecipeDetailState> {
  RecipeDetailCubit({
    required GetRecipeDetails getRecipeDetails,
    FeaturedRecipe? previewRecipe,
  })  : _getRecipeDetails = getRecipeDetails,
        super(RecipeDetailState(previewRecipe: previewRecipe));

  final GetRecipeDetails _getRecipeDetails;

  Future<void> load() async {
    emit(
      state.copyWith(
        status: RecipeDetailStatus.loading,
        resetErrorMessage: true,
      ),
    );
    try {
      final details = await _getRecipeDetails();
      emit(
        state.copyWith(
          status: RecipeDetailStatus.success,
          details: details,
          resetErrorMessage: true,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: RecipeDetailStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
