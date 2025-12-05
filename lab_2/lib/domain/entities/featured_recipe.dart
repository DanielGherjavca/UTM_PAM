class FeaturedRecipe {
  const FeaturedRecipe({
    this.id,
    required this.title,
    required this.minutes,
    required this.rating,
    required this.image,
    this.category = 'All',
    this.isBookmarked = false,
  });

  final int? id;
  final String title;
  final int minutes;
  final double rating;
  final String image;
  final String category;
  final bool isBookmarked;

  FeaturedRecipe copyWith({
    int? id,
    String? title,
    int? minutes,
    double? rating,
    String? image,
    String? category,
    bool? isBookmarked,
  }) {
    return FeaturedRecipe(
      id: id ?? this.id,
      title: title ?? this.title,
      minutes: minutes ?? this.minutes,
      rating: rating ?? this.rating,
      image: image ?? this.image,
      category: category ?? this.category,
      isBookmarked: isBookmarked ?? this.isBookmarked,
    );
  }
}
