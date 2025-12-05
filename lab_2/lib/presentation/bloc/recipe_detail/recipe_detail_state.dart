part of 'recipe_detail_cubit.dart';

enum RecipeDetailStatus { initial, loading, success, failure }

class RecipeDetailState extends Equatable {
  const RecipeDetailState({
    this.status = RecipeDetailStatus.initial,
    this.details,
    this.errorMessage,
    this.previewRecipe,
  });

  final RecipeDetailStatus status;
  final RecipeDetails? details;
  final String? errorMessage;
  final FeaturedRecipe? previewRecipe;

  RecipeOverview get headerRecipe {
    if (details != null) {
      return details!.recipe;
    }
    final preview = previewRecipe;
    if (preview != null) {
      return RecipeOverview(
        id: preview.id,
        title: preview.title,
        image: preview.image,
        rating: preview.rating,
        reviewsLabel: '',
        cookTime: '${preview.minutes} mins',
        isBookmarked: preview.isBookmarked,
      );
    }
    return const RecipeOverview(
      title: 'Unknown recipe',
      image: '',
      rating: 0,
      reviewsLabel: '',
      cookTime: '',
    );
  }

  RecipeDetailState copyWith({
    RecipeDetailStatus? status,
    RecipeDetails? details,
    String? errorMessage,
    FeaturedRecipe? previewRecipe,
    bool resetErrorMessage = false,
  }) {
    return RecipeDetailState(
      status: status ?? this.status,
      details: details ?? this.details,
      previewRecipe: previewRecipe ?? this.previewRecipe,
      errorMessage: resetErrorMessage
          ? null
          : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        status,
        details,
        errorMessage,
        previewRecipe,
      ];
}
