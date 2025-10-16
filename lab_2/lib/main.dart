import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const accentColor = Color(0xFF17A076);
const subtitleColor = Color(0xFF8E9095);
const borderColor = Color(0xFFE2E3E7);

class FeaturedRecipe {
  final String title;
  final int minutes;
  final double rating;
  final String imageAsset;
  final String category;

  const FeaturedRecipe({
    required this.title,
    required this.minutes,
    required this.rating,
    required this.imageAsset,
    required this.category,
  });
}

class QuickRecipe {
  final String title;
  final double rating;
  final String author;
  final String authorAvatar;
  final int minutes;
  final String imageAsset;

  const QuickRecipe({
    required this.title,
    required this.rating,
    required this.author,
    required this.authorAvatar,
    required this.minutes,
    required this.imageAsset,
  });
}

const categoryLabels = <String>['All', 'Indian', 'Italian', 'Asian', 'Chinese'];

const featuredRecipes = <FeaturedRecipe>[
  FeaturedRecipe(
    title: 'Classic Greek Salad',
    minutes: 15,
    rating: 4.5,
    imageAsset: 'assets/images/clasic-greek-salat.png',
    category: 'Italian',
  ),
  FeaturedRecipe(
    title: 'Crunchy Nut Coleslaw',
    minutes: 10,
    rating: 3.5,
    imageAsset: 'assets/images/crunky-nut.png',
    category: 'Asian',
  ),
  FeaturedRecipe(
    title: 'Shrimp & Chicken Jambalaya',
    minutes: 10,
    rating: 3,
    imageAsset: 'assets/images/Shrimp Chicken Andouille Sausage Jambalaya.png',
    category: 'Chinese',
  ),
  FeaturedRecipe(
    title: 'Barbecue Chicken Jollof Rice',
    minutes: 10,
    rating: 4.5,
    imageAsset: 'assets/images/Barbecue Chicken Jollof Rice.png',
    category: 'Indian',
  ),
  FeaturedRecipe(
    title: 'Portuguese Piri Piri Chicken',
    minutes: 10,
    rating: 4.5,
    imageAsset: 'assets/images/Portuguese Piri Piri Chicken.png',
    category: 'Asian',
  ),
];

const quickRecipes = <QuickRecipe>[
  QuickRecipe(
    title: 'Steak with tomato salsa',
    rating: 4.8,
    author: 'James Milner',
    authorAvatar: 'https://i.pravatar.cc/100?img=11',
    minutes: 20,
    imageAsset: 'assets/images/buter.png',
  ),
  QuickRecipe(
    title: 'Pilaf sweet peppers',
    rating: 4.6,
    author: 'Laura Smith',
    authorAvatar: 'https://i.pravatar.cc/100?img=12',
    minutes: 18,
    imageAsset: 'assets/images/hotdog.png',
  ),
  QuickRecipe(
    title: 'Jambalaya express',
    rating: 4.4,
    author: 'Eric Wade',
    authorAvatar: 'https://i.pravatar.cc/100?img=15',
    minutes: 22,
    imageAsset: 'assets/images/omlette.png',
  ),
];

void main() {
  runApp(const RecipeGreetingApp());
}

class RecipeGreetingApp extends StatelessWidget {
  const RecipeGreetingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipe Greeting',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFDFDFD),
      ),
      home: const GreetingScreen(),
      routes: {DetailPage.routeName: (_) => const DetailPage()},
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label, required this.selected});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    const activeColor = Color(0xFF129575);
    final textColor = selected ? Colors.white : activeColor.withOpacity(0.75);

    return SizedBox(
      height: 36,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: selected ? activeColor : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: selected ? 18 : 16,
            vertical: 6,
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 11,
                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class RecipeCard extends StatelessWidget {
  const RecipeCard({super.key, required this.data});

  final FeaturedRecipe data;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(
        context,
      ).pushNamed(DetailPage.routeName, arguments: data),
      child: SizedBox(
        width: 150,
        height: 240,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              top: 55,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 60, 12, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        data.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: const Color(0xFF484848),
                        ),
                      ),
                      const Spacer(),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Time',
                          style: GoogleFonts.poppins(
                            color: const Color(0xFFA9A9A9),
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Text(
                            '${data.minutes} Mins',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 11,
                              color: const Color(0xFF484848),
                            ),
                          ),
                          const Spacer(),
                          Container(
                            height: 32,
                            width: 32,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.bookmark_border_rounded,
                              color: accentColor,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: -10,
              left: 0,
              right: 0,
              child: Align(
                alignment: Alignment.topCenter,
                child: Container(
                  height: 114,
                  width: 114,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 20,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(data.imageAsset, fit: BoxFit.cover),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 10,
              right: -16,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE6B0),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      size: 16,
                      color: Color(0xFFFFC107),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      data.rating.toStringAsFixed(1),
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NewRecipeCard extends StatelessWidget {
  const NewRecipeCard({super.key, required this.data});

  final QuickRecipe data;

  @override
  Widget build(BuildContext context) {
    final words = data.title.split(' ');
    final displayTitle = words.length > 3
        ? '${words.take(3).join(' ')}...'
        : data.title;

    return GestureDetector(
      onTap: () => Navigator.of(context).pushNamed(
        DetailPage.routeName,
        arguments: FeaturedRecipe(
          title: data.title,
          minutes: data.minutes,
          rating: data.rating,
          imageAsset: data.imageAsset,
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
                        color: Colors.black.withOpacity(0.05),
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
                      color: Colors.black.withOpacity(0.12),
                      blurRadius: 18,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(data.imageAsset, fit: BoxFit.cover),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  static const routeName = '/detail';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final FeaturedRecipe recipe = args is FeaturedRecipe
        ? args
        : featuredRecipes.first;

    const authorName = 'Laura Wilson';
    const authorLocation = 'Lagos, Nigeria';
    const reviewsLabel = '13k Reviews';

    const ingredients = [
      _Ingredient(
        title: 'Tomatoes',
        amount: '500g',
        assetPath: 'assets/images/tomatos.png',
      ),
      _Ingredient(
        title: 'Cabbage',
        amount: '300g',
        assetPath: 'assets/images/cabbage.png',
      ),
      _Ingredient(
        title: 'Taco',
        amount: '300g',
        assetPath: 'assets/images/taco.png',
      ),
      _Ingredient(
        title: 'Slice Bread',
        amount: '300g',
        assetPath: 'assets/images/Image.png',
      ),
    ];

    const steps = [
      'Toast the buns until lightly crisp on both sides.',
      'Season the chicken, then grill it for 6 minutes per side.',
      'Assemble the burger with sauce, veggies, and fries on the side.',
    ];

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F8FA),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minHeight: 36,
                        minWidth: 36,
                      ),
                      splashRadius: 20,
                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: Colors.black,
                        size: 20,
                      ),
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                    const Spacer(),
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minHeight: 36,
                        minWidth: 36,
                      ),
                      splashRadius: 20,
                      icon: const Icon(
                        Icons.more_horiz,
                        color: Colors.black,
                        size: 24,
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HeaderCard(recipe: recipe),
                      const SizedBox(height: 20),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              recipe.title,
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Text(
                            '($reviewsLabel)',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          const CircleAvatar(
                            radius: 18,
                            backgroundImage: NetworkImage(
                              'https://i.pravatar.cc/120?img=32',
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  authorName,
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.location_on_outlined,
                                      size: 16,
                                      color: Color(0xFFB2B3B8),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      authorLocation,
                                      style: GoogleFonts.poppins(
                                        fontSize: 11,
                                        color: const Color(0xFFB2B3B8),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: accentColor,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 26,
                                vertical: 12,
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              'Follow',
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        height: 44,
                        child: TabBar(
                          indicator: BoxDecoration(
                            color: accentColor,
                            borderRadius: BorderRadius.circular(22),
                          ),
                          indicatorColor: Colors.transparent,
                          dividerColor: Colors.transparent,
                          indicatorSize: TabBarIndicatorSize.tab,
                          indicatorPadding:
                              const EdgeInsets.symmetric(horizontal: 4),
                          labelPadding: EdgeInsets.zero,
                          overlayColor: MaterialStateProperty.all(
                            Colors.transparent,
                          ),
                          labelStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                          unselectedLabelStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                          ),
                          labelColor: Colors.white,
                          unselectedLabelColor: const Color(0xFF8E8F92),
                          tabs: const [
                            Tab(child: _DetailTabLabel('Ingredient')),
                            Tab(child: _DetailTabLabel('Procedure')),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.room_service_outlined,
                                size: 18,
                                color: Color(0xFFB2B3B8),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '1 serve',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: const Color(0xFFB2B3B8),
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '${ingredients.length} Items',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: const Color(0xFFB2B3B8),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        height: 320,
                        child: TabBarView(
                          children: [
                            ListView.separated(
                              itemCount: ingredients.length,
                              physics: const BouncingScrollPhysics(),
                              padding: EdgeInsets.zero,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                return _IngredientTile(
                                  item: ingredients[index],
                                );
                              },
                            ),
                            ListView.separated(
                              itemCount: steps.length,
                              physics: const BouncingScrollPhysics(),
                              padding: EdgeInsets.zero,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                return _StepTile(
                                  stepNumber: index + 1,
                                  text: steps[index],
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 36),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.recipe});

  final FeaturedRecipe recipe;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Image.asset(
            recipe.imageAsset,
            height: 190,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          right: 16,
          top: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFFFD78B),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star, size: 16, color: Color(0xFFFFA000)),
                const SizedBox(width: 4),
                Text(
                  recipe.rating.toStringAsFixed(1),
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          right: 16,
          bottom: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.55),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.access_time, size: 16, color: Colors.white),
                const SizedBox(width: 6),
                Text(
                  '${recipe.minutes} min',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  height: 28,
                  width: 28,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.bookmark_border,
                    size: 16,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Ingredient {
  final String title;
  final String amount;
  final String assetPath;

  const _Ingredient({
    required this.title,
    required this.amount,
    required this.assetPath,
  });
}

class _IngredientTile extends StatelessWidget {
  const _IngredientTile({required this.item});

  final _Ingredient item;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 82,
      decoration: BoxDecoration(
        color: const Color(0xFFD9D9D9),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(item.assetPath, height: 50, width: 50, fit: BoxFit.cover),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                item.title,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF121212),
                ),
              ),
            ),
            Text(
              item.amount,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF9E9FA3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailTabLabel extends StatelessWidget {
  const _DetailTabLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Center(
        child: Text(text),
      ),
    );
  }
}

class _StepTile extends StatelessWidget {
  const _StepTile({required this.stepNumber, required this.text});

  final int stepNumber;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 36,
            width: 36,
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Text(
              '$stepNumber',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                color: accentColor,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: const Color(0xFF484848),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class GreetingScreen extends StatefulWidget {
  const GreetingScreen({super.key});

  @override
  State<GreetingScreen> createState() => _GreetingScreenState();
}

class _GreetingScreenState extends State<GreetingScreen> {
  String selectedCategory = categoryLabels.first;

  @override
  Widget build(BuildContext context) {
    final filteredRecipes = selectedCategory == 'All'
        ? featuredRecipes
        : featuredRecipes
              .where((recipe) => recipe.category == selectedCategory)
              .toList();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Hello Inochentii',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF101010),
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'What are you cooking today?',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF8E9095),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFD18B),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        'assets/images/Avatar.png',
                        height: 48,
                        width: 48,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search recipe',
                        hintStyle: const TextStyle(
                          color: Color(0xFFB8BBC1),
                          fontSize: 16,
                        ),
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Color(0xFFB8BBC1),
                          size: 24,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 18,
                          horizontal: 20,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: const BorderSide(color: borderColor),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: const BorderSide(color: borderColor),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: const BorderSide(color: accentColor),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 18),
                  Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: accentColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.tune,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categoryLabels.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 20),
                  itemBuilder: (context, index) {
                    final label = categoryLabels[index];
                    final selected = label == selectedCategory;
                    return GestureDetector(
                      onTap: () {
                        setState(() => selectedCategory = label);
                      },
                      child: _CategoryChip(label: label, selected: selected),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 250,
                child: ListView.separated(
                  clipBehavior: Clip.none,
                  scrollDirection: Axis.horizontal,
                  itemCount: filteredRecipes.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 15),
                  itemBuilder: (context, index) {
                    return RecipeCard(data: filteredRecipes[index]);
                  },
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'New Recipes',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                height: 125,
                child: ListView.separated(
                  clipBehavior: Clip.none,
                  scrollDirection: Axis.horizontal,
                  itemCount: quickRecipes.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 15),
                  itemBuilder: (context, index) {
                    return NewRecipeCard(data: quickRecipes[index]);
                  },
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
