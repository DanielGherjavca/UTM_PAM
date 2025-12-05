import 'package:lab_2/domain/entities/featured_recipe.dart';
import 'package:lab_2/domain/entities/quick_recipe.dart';
import 'package:lab_2/domain/entities/user_profile.dart';

class RecipeFeed {
  const RecipeFeed({
    required this.categories,
    required this.featured,
    required this.quick,
    required this.user,
    required this.searchPlaceholder,
    required this.selectedCategory,
  });

  final List<String> categories;
  final List<FeaturedRecipe> featured;
  final List<QuickRecipe> quick;
  final UserProfile user;
  final String searchPlaceholder;
  final String selectedCategory;
}
