class QuickRecipe {
  final String title;
  final double rating;
  final String author;
  final String authorAvatar;
  final int minutes;
  final String image;

  const QuickRecipe({
    required this.title,
    required this.rating,
    required this.author,
    required this.authorAvatar,
    required this.minutes,
    required this.image,
  });

  factory QuickRecipe.fromJson(Map<String, dynamic> json) {
    return QuickRecipe(
      title: json['title'] as String? ?? json['name'] as String? ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      author: json['author'] as String? ?? '',
      authorAvatar: json['authorAvatar'] as String? ??
          json['author_image'] as String? ??
          '',
      minutes: _parseMinutes(json['minutes'] ?? json['time']),
      image: json['image'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'rating': rating,
      'author': author,
      'authorAvatar': authorAvatar,
      'minutes': minutes,
      'image': image,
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
