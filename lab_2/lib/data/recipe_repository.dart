import 'package:lab_2/models/recipe_data.dart';
import 'package:lab_2/v2.dart' as v2;

class RecipeRepository {
  Future<RecipeData> loadRecipes() async {
    // Simulate async loading to keep the same BLoC flow.
    await Future<void>.delayed(const Duration(milliseconds: 200));
    final data = Map<String, dynamic>.from(v2.list as Map);
    return RecipeData.fromJson(data);
  }
}
