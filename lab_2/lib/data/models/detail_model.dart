import 'package:lab_2/domain/entities/recipe_details.dart';

class RecipeDetailModel {
  RecipeDetailModel({
    required this.recipe,
    required this.chef,
    required this.serves,
    required this.totalItems,
    required this.ingredients,
  });

  final RecipeOverviewModel recipe;
  final ChefModel chef;
  final String serves;
  final int totalItems;
  final List<IngredientModel> ingredients;

  factory RecipeDetailModel.fromJson(Map<String, dynamic> json) {
    return RecipeDetailModel(
      recipe: RecipeOverviewModel.fromJson(
        (json['recipe'] as Map<String, dynamic>? ?? const {}),
      ),
      chef: ChefModel.fromJson(
        (json['chef'] as Map<String, dynamic>? ?? const {}),
      ),
      serves: (json['serving'] as Map<String, dynamic>?)?['serves']
              as String? ??
          '1 serve',
      totalItems: _parseTotalItems(
        (json['serving'] as Map<String, dynamic>?)?['total_items'],
      ),
      ingredients: (json['ingredients'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(IngredientModel.fromJson)
          .toList(),
    );
  }

  RecipeDetails toDomain({List<String> procedureSteps = const []}) {
    return RecipeDetails(
      recipe: recipe.toDomain(),
      chef: chef.toDomain(),
      serves: serves,
      totalItems: totalItems,
      ingredients: ingredients.map((item) => item.toDomain()).toList(),
      procedureSteps: procedureSteps.isEmpty
          ? const [
              'Toast the buns until lightly crisp on both sides.',
              'Season the chicken, then grill it for 6 minutes per side.',
              'Assemble the burger with sauce, veggies, and fries on the side.',
            ]
          : procedureSteps,
    );
  }
}

class RecipeOverviewModel {
  RecipeOverviewModel({
    this.id,
    required this.title,
    required this.image,
    required this.rating,
    required this.reviewsLabel,
    required this.cookTime,
    required this.isBookmarked,
  });

  final int? id;
  final String title;
  final String image;
  final double rating;
  final String reviewsLabel;
  final String cookTime;
  final bool isBookmarked;

  factory RecipeOverviewModel.fromJson(Map<String, dynamic> json) {
    return RecipeOverviewModel(
      id: json['id'] as int?,
      title: json['title'] as String? ?? '',
      image: json['image'] as String? ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      reviewsLabel: json['reviews'] as String? ?? '',
      cookTime: json['cook_time'] as String? ?? '',
      isBookmarked: json['is_bookmarked'] as bool? ?? false,
    );
  }

  RecipeOverview toDomain() {
    return RecipeOverview(
      id: id,
      title: title,
      image: image,
      rating: rating,
      reviewsLabel: reviewsLabel,
      cookTime: cookTime,
      isBookmarked: isBookmarked,
    );
  }
}

class ChefModel {
  ChefModel({
    required this.name,
    required this.profileImage,
    required this.location,
    required this.isFollowing,
  });

  final String name;
  final String profileImage;
  final String location;
  final bool isFollowing;

  factory ChefModel.fromJson(Map<String, dynamic> json) {
    return ChefModel(
      name: json['name'] as String? ?? '',
      profileImage: json['profile_image'] as String? ?? '',
      location: json['location'] as String? ?? '',
      isFollowing: json['is_following'] as bool? ?? false,
    );
  }

  Chef toDomain() {
    return Chef(
      name: name,
      profileImage: profileImage,
      location: location,
      isFollowing: isFollowing,
    );
  }
}

class IngredientModel {
  IngredientModel({
    this.id,
    required this.name,
    required this.quantity,
    required this.icon,
  });

  final int? id;
  final String name;
  final String quantity;
  final String icon;

  factory IngredientModel.fromJson(Map<String, dynamic> json) {
    return IngredientModel(
      id: json['id'] as int?,
      name: json['name'] as String? ?? '',
      quantity: json['quantity'] as String? ?? '',
      icon: json['icon'] as String? ?? '',
    );
  }

  Ingredient toDomain() {
    return Ingredient(
      id: id,
      name: name,
      quantity: quantity,
      icon: icon,
    );
  }
}

int _parseTotalItems(dynamic raw) {
  if (raw is num) {
    return raw.toInt();
  }
  if (raw is String) {
    final value = int.tryParse(raw);
    if (value != null) {
      return value;
    }
  }
  return 0;
}
