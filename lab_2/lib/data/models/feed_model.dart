import 'package:lab_2/domain/entities/featured_recipe.dart';
import 'package:lab_2/domain/entities/quick_recipe.dart';
import 'package:lab_2/domain/entities/recipe_feed.dart';
import 'package:lab_2/domain/entities/user_profile.dart';

class RecipeFeedModel {
  RecipeFeedModel({
    required this.categories,
    required this.featured,
    required this.quick,
    required this.searchPlaceholder,
    required this.selectedCategory,
    required this.user,
  });

  final List<String> categories;
  final List<FeaturedRecipeModel> featured;
  final List<QuickRecipeModel> quick;
  final String searchPlaceholder;
  final String selectedCategory;
  final UserModel user;

  factory RecipeFeedModel.fromJson(Map<String, dynamic> json) {
    final filters = (json['filters'] as Map<dynamic, dynamic>?) ?? {};
    final rawCategories =
        filters['categories'] as List<dynamic>? ?? const ['All'];
    final categories = <String>[];
    String? selectedCategory;

    for (final entry in rawCategories) {
      if (entry is Map) {
        final name = entry['name']?.toString() ?? '';
        if (name.isNotEmpty) {
          categories.add(name);
          if (entry['selected'] == true && selectedCategory == null) {
            selectedCategory = name;
          }
        }
      } else {
        final name = entry.toString();
        if (name.isNotEmpty) {
          categories.add(name);
        }
      }
    }

    if (categories.isEmpty) {
      categories.add('All');
    }
    selectedCategory ??= categories.first;

    final featured = (json['recipes'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(FeaturedRecipeModel.fromJson)
        .toList();

    final quick = (json['new_recipes'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(QuickRecipeModel.fromJson)
        .toList();

    return RecipeFeedModel(
      categories: categories,
      featured: featured,
      quick: quick,
      searchPlaceholder:
          filters['search_placeholder'] as String? ?? 'Search recipe',
      selectedCategory: selectedCategory,
      user: UserModel.fromJson(
        (json['user'] as Map<dynamic, dynamic>?) ?? const {},
      ),
    );
  }

  RecipeFeed toDomain() {
    final nonAllCategories = categories.where((c) => c != 'All').toList();
    final mappedFeatured = <FeaturedRecipe>[];

    for (var index = 0; index < featured.length; index++) {
      final item = featured[index].toDomain();
      final category =
          (item.category.isNotEmpty && item.category != 'All')
              ? item.category
              : (nonAllCategories.isEmpty
                  ? 'All'
                  : nonAllCategories[index % nonAllCategories.length]);
      mappedFeatured.add(item.copyWith(category: category));
    }

    return RecipeFeed(
      categories: categories.isEmpty ? const ['All'] : categories,
      featured: mappedFeatured,
      quick: quick.map((item) => item.toDomain()).toList(),
      user: user.toDomain(),
      searchPlaceholder: searchPlaceholder,
      selectedCategory: selectedCategory,
    );
  }
}

class FeaturedRecipeModel {
  FeaturedRecipeModel({
    this.id,
    required this.title,
    required this.minutes,
    required this.rating,
    required this.image,
    required this.category,
    required this.isBookmarked,
  });

  final int? id;
  final String title;
  final int minutes;
  final double rating;
  final String image;
  final String category;
  final bool isBookmarked;

  factory FeaturedRecipeModel.fromJson(Map<String, dynamic> json) {
    return FeaturedRecipeModel(
      id: json['id'] as int?,
      title: json['title'] as String? ?? json['name'] as String? ?? '',
      minutes: _parseMinutes(json['minutes'] ?? json['time']),
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      image: json['image'] as String? ?? '',
      category: json['category'] as String? ?? 'All',
      isBookmarked: json['is_bookmarked'] as bool? ?? false,
    );
  }

  FeaturedRecipe toDomain() {
    return FeaturedRecipe(
      id: id,
      title: title,
      minutes: minutes,
      rating: rating,
      image: image,
      category: category,
      isBookmarked: isBookmarked,
    );
  }
}

class QuickRecipeModel {
  QuickRecipeModel({
    this.id,
    required this.title,
    required this.rating,
    required this.author,
    required this.authorAvatar,
    required this.minutes,
    required this.image,
  });

  final int? id;
  final String title;
  final double rating;
  final String author;
  final String authorAvatar;
  final int minutes;
  final String image;

  factory QuickRecipeModel.fromJson(Map<String, dynamic> json) {
    return QuickRecipeModel(
      id: json['id'] as int?,
      title: json['title'] as String? ?? json['name'] as String? ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      author: json['author'] as String? ?? '',
      authorAvatar:
          json['authorAvatar'] as String? ??
          json['author_image'] as String? ??
          '',
      minutes: _parseMinutes(json['minutes'] ?? json['time']),
      image: json['image'] as String? ?? '',
    );
  }

  QuickRecipe toDomain() {
    return QuickRecipe(
      id: id,
      title: title,
      rating: rating,
      author: author,
      authorAvatar: authorAvatar,
      minutes: minutes,
      image: image,
    );
  }
}

class UserModel {
  UserModel({
    required this.name,
    required this.greeting,
    required this.avatar,
  });

  final String name;
  final String greeting;
  final String avatar;

  factory UserModel.fromJson(Map<dynamic, dynamic> json) {
    return UserModel(
      name: json['name'] as String? ?? 'Guest',
      greeting: json['greeting'] as String? ?? 'Welcome back!',
      avatar: json['profile_image'] as String? ??
          json['avatar'] as String? ??
          'assets/images/Avatar.png',
    );
  }

  UserProfile toDomain() {
    return UserProfile(
      name: name,
      greeting: greeting,
      avatar: avatar,
    );
  }
}

int _parseMinutes(dynamic raw) {
  if (raw is num) {
    return raw.toInt();
  }
  if (raw is String) {
    final match = RegExp(r'\d+').firstMatch(raw);
    if (match != null) {
      final value = int.tryParse(match.group(0)!);
      if (value != null) {
        return value;
      }
    }
  }
  return 0;
}
