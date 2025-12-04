part of 'recipe_bloc.dart';

abstract class RecipeEvent extends Equatable {
  const RecipeEvent();

  @override
  List<Object?> get props => [];
}

class RecipeRequested extends RecipeEvent {
  const RecipeRequested();
}

class RecipeCategorySelected extends RecipeEvent {
  const RecipeCategorySelected(this.category);

  final String category;

  @override
  List<Object?> get props => [category];
}
