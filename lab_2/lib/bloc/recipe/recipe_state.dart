part of 'recipe_bloc.dart';

enum RecipeStatus { initial, loading, success, failure }

class RecipeState extends Equatable {
  const RecipeState({
    this.status = RecipeStatus.initial,
    this.categories = const ['All'],
    this.featured = const <FeaturedRecipe>[],
    this.quick = const <QuickRecipe>[],
    this.selectedCategory = 'All',
    this.userName = 'Guest',
    this.userGreeting = 'Welcome back!',
    this.avatarPath = 'assets/images/Avatar.png',
    this.searchPlaceholder = 'Search recipe',
    this.errorMessage,
  });

  final RecipeStatus status;
  final List<String> categories;
  final List<FeaturedRecipe> featured;
  final List<QuickRecipe> quick;
  final String selectedCategory;
  final String userName;
  final String userGreeting;
  final String avatarPath;
  final String searchPlaceholder;
  final String? errorMessage;

  List<FeaturedRecipe> get filteredRecipes {
    final hasMappedCategories =
        featured.any((recipe) => recipe.category != 'All');

    if (selectedCategory == 'All' || !hasMappedCategories) {
      return featured;
    }
    return featured
        .where((recipe) => recipe.category == selectedCategory)
        .toList();
  }

  RecipeState copyWith({
    RecipeStatus? status,
    List<String>? categories,
    List<FeaturedRecipe>? featured,
    List<QuickRecipe>? quick,
    String? selectedCategory,
    String? userName,
    String? userGreeting,
    String? avatarPath,
    String? searchPlaceholder,
    String? errorMessage,
    bool resetErrorMessage = false,
  }) {
    return RecipeState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      featured: featured ?? this.featured,
      quick: quick ?? this.quick,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      userName: userName ?? this.userName,
      userGreeting: userGreeting ?? this.userGreeting,
      avatarPath: avatarPath ?? this.avatarPath,
      searchPlaceholder: searchPlaceholder ?? this.searchPlaceholder,
      errorMessage: resetErrorMessage
          ? null
          : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        status,
        categories,
        featured,
        quick,
        selectedCategory,
        userName,
        userGreeting,
        avatarPath,
        searchPlaceholder,
        errorMessage,
      ];
}
