import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:lab_2/domain/entities/featured_recipe.dart';
import 'package:lab_2/domain/entities/quick_recipe.dart';
import 'package:lab_2/domain/usecases/get_recipe_feed.dart';

part 'recipe_event.dart';
part 'recipe_state.dart';

class RecipeBloc extends Bloc<RecipeEvent, RecipeState> {
  RecipeBloc({required GetRecipeFeed getRecipeFeed})
      : _getRecipeFeed = getRecipeFeed,
        super(const RecipeState()) {
    on<RecipeRequested>(_onRecipeRequested);
    on<RecipeCategorySelected>(_onCategorySelected);
  }

  final GetRecipeFeed _getRecipeFeed;

  Future<void> _onRecipeRequested(
    RecipeRequested event,
    Emitter<RecipeState> emit,
  ) async {
    emit(state.copyWith(
      status: RecipeStatus.loading,
      resetErrorMessage: true,
    ));
    try {
      final data = await _getRecipeFeed();
      emit(
        state.copyWith(
          status: RecipeStatus.success,
          categories: data.categories,
          featured: data.featured,
          quick: data.quick,
          selectedCategory: data.selectedCategory,
          userName: data.user.name,
          userGreeting: data.user.greeting,
          avatarPath: data.user.avatar,
          searchPlaceholder: data.searchPlaceholder,
          resetErrorMessage: true,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: RecipeStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  void _onCategorySelected(
    RecipeCategorySelected event,
    Emitter<RecipeState> emit,
  ) {
    if (state.categories.isEmpty ||
        !state.categories.contains(event.category) ||
        state.selectedCategory == event.category) {
      return;
    }

    emit(state.copyWith(selectedCategory: event.category));
  }
}
