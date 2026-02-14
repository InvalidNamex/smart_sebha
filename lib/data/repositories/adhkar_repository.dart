import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/adhkar_category.dart';

class AdhkarRepository {
  List<AdhkarCategory>? _cachedCategories;

  Future<List<AdhkarCategory>> loadCategories() async {
    if (_cachedCategories != null) return _cachedCategories!;

    final jsonString = await rootBundle.loadString('resources/adhkar.json');
    final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;

    _cachedCategories = jsonList
        .map((e) => AdhkarCategory.fromJson(e as Map<String, dynamic>))
        .toList();

    return _cachedCategories!;
  }

  Future<List<AdhkarCategory>> searchCategories(String query) async {
    final categories = await loadCategories();
    if (query.isEmpty) return categories;
    return categories.where((c) => c.category.contains(query)).toList();
  }

  Future<AdhkarCategory?> getCategoryById(int id) async {
    final categories = await loadCategories();
    try {
      return categories.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }
}
