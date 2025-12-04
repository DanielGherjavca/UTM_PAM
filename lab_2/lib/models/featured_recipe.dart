class FeaturedRecipe {
  final String title;
  final int minutes;
  final double rating;
  final String image;
  final String category;

  const FeaturedRecipe({
    required this.title,
    required this.minutes,
    required this.rating,
    required this.image,
    required this.category,
  });

  factory FeaturedRecipe.fromJson(Map<String, dynamic> json) {
    return FeaturedRecipe(
      title: json['title'] as String? ?? json['name'] as String? ?? '',
      minutes: _parseMinutes(json['minutes'] ?? json['time']),
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      image: json['image'] as String? ?? '',
      category: json['category'] as String? ?? 'All',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'minutes': minutes,
      'rating': rating,
      'image': image,
      'category': category,
    };
  }
}

int _parseMinutes(dynamic raw) {
  if (raw is num) {
    return raw.toInt();
  }
  if (raw is String) {
    final match = RegExp(r'\d+').firstMatch(raw);
    if (match != null) {
      return int.tryParse(match.group(0)!) ?? 0;
    }
  }
  return 0;
}
