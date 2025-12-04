import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:lab_2/data/recipe_repository.dart';
import 'package:lab_2/models/featured_recipe.dart';
import 'package:lab_2/models/quick_recipe.dart';

part 'recipe_event.dart';
part 'recipe_state.dart';

class RecipeBloc extends Bloc<RecipeEvent, RecipeState> {
  RecipeBloc({required RecipeRepository repository})
      : _repository = repository,
        super(const RecipeState()) {
    on<RecipeRequested>(_onRecipeRequested);
    on<RecipeCategorySelected>(_onCategorySelected);
  }

  final RecipeRepository _repository;

  Future<void> _onRecipeRequested(
    RecipeRequested event,
    Emitter<RecipeState> emit,
  ) async {
    emit(state.copyWith(
      status: RecipeStatus.loading,
      resetErrorMessage: true,
    ));
    try {
      final data = await _repository.loadRecipes();
      emit(
        state.copyWith(
          status: RecipeStatus.success,
          categories: data.categories,
          featured: data.featured,
          quick: data.quick,
          selectedCategory: data.selectedCategory ??
              (data.categories.isNotEmpty ? data.categories.first : 'All'),
          userName: data.userName,
          userGreeting: data.userGreeting,
          avatarPath: data.userAvatar,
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
