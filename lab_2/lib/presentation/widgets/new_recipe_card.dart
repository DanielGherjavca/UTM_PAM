import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lab_2/domain/entities/featured_recipe.dart';
import 'package:lab_2/domain/entities/quick_recipe.dart';
import 'package:lab_2/presentation/screens/detail/detail_page.dart';

class NewRecipeCard extends StatelessWidget {
  const NewRecipeCard({super.key, required this.data});

  final QuickRecipe data;

  @override
  Widget build(BuildContext context) {
    final words = data.title.split(' ');
    final displayTitle =
        words.length > 3 ? '${words.take(3).join(' ')}...' : data.title;

    return GestureDetector(
      onTap: () => Navigator.of(context).pushNamed(
        DetailPage.routeName,
        arguments: FeaturedRecipe(
          title: data.title,
          minutes: data.minutes,
          rating: data.rating,
          image: data.image,
          category: 'All',
        ),
      ),
      child: SizedBox(
        width: 270,
        height: 120,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: SizedBox(
                height: 104,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 18,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          displayTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: const Color(0xFF484848),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: List.generate(
                            5,
                            (_) => const Icon(
                              Icons.star,
                              size: 16,
                              color: Color(0xFFFFC107),
                            ),
                          ),
                        ),
                        const Spacer(),
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 13,
                              backgroundImage: NetworkImage(data.authorAvatar),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'By ${data.author}',
                                style: GoogleFonts.poppins(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xFFA9A9A9),
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.access_time,
                              size: 16,
                              color: Color(0xFFA9A9A9),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${data.minutes} mins',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xFFA9A9A9),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: -20,
              right: 12,
              child: Container(
                height: 84,
                width: 84,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 18,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: _buildQuickImage(data.image),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildQuickImage(String path) {
  if (path.startsWith('http')) {
    return Image.network(path, fit: BoxFit.cover);
  }
  return Image.asset(path, fit: BoxFit.cover);
}
