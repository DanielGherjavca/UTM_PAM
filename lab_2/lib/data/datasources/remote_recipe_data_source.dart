import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:lab_2/data/models/detail_model.dart';
import 'package:lab_2/data/models/feed_model.dart';

abstract class RecipeRemoteDataSource {
  Future<RecipeFeedModel> fetchFeed();
  Future<RecipeDetailModel> fetchDetails();
}

class RecipeRemoteDataSourceImpl implements RecipeRemoteDataSource {
  RecipeRemoteDataSourceImpl({http.Client? client})
      : _client = client ?? http.Client();

  final http.Client _client;
  static const _baseUrl = 'https://test-api-jlbn.onrender.com';

  @override
  Future<RecipeFeedModel> fetchFeed() async {
    final response = await _client.get(Uri.parse('$_baseUrl/v2/feed'));
    if (response.statusCode != 200) {
      throw Exception('Failed to load feed (${response.statusCode}).');
    }
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    return RecipeFeedModel.fromJson(body);
  }

  @override
  Future<RecipeDetailModel> fetchDetails() async {
    final response = await _client.get(Uri.parse('$_baseUrl/v2/feed/details'));
    if (response.statusCode != 200) {
      throw Exception('Failed to load recipe details (${response.statusCode}).');
    }
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    return RecipeDetailModel.fromJson(body);
  }
}
