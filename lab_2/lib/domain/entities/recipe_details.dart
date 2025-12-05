class RecipeOverview {
  const RecipeOverview({
    this.id,
    required this.title,
    required this.image,
    required this.rating,
    required this.reviewsLabel,
    required this.cookTime,
    this.isBookmarked = false,
  });

  final int? id;
  final String title;
  final String image;
  final double rating;
  final String reviewsLabel;
  final String cookTime;
  final bool isBookmarked;
}

class Chef {
  const Chef({
    required this.name,
    required this.profileImage,
    required this.location,
    this.isFollowing = false,
  });

  final String name;
  final String profileImage;
  final String location;
  final bool isFollowing;
}

class Ingredient {
  const Ingredient({
    this.id,
    required this.name,
    required this.quantity,
    required this.icon,
  });

  final int? id;
  final String name;
  final String quantity;
  final String icon;
}

class RecipeDetails {
  const RecipeDetails({
    required this.recipe,
    required this.chef,
    required this.serves,
    required this.totalItems,
    required this.ingredients,
    required this.procedureSteps,
  });

  final RecipeOverview recipe;
  final Chef chef;
  final String serves;
  final int totalItems;
  final List<Ingredient> ingredients;
  final List<String> procedureSteps;
}
