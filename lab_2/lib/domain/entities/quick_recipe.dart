class QuickRecipe {
  const QuickRecipe({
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
}
