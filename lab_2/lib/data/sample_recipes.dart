import 'package:lab_2/models/featured_recipe.dart';
import 'package:lab_2/models/quick_recipe.dart';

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
