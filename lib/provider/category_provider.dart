import 'package:flutter/material.dart';
import 'package:yoga_and_diet/models/yoga_api.dart';
import 'package:yoga_and_diet/pages/library_pages/meditation_pages/yoga_categories.dart';

class CategoriesProvider extends ChangeNotifier {
  Categories? _categories;

  Categories? get categories => _categories;

  Future<void> fetchData() async {
    // Fetch data from API and parse it into Categories instance
    // For example:
    final Map<String, dynamic> jsonData = await ApiService().fetchCategories();
    _categories = Categories.fromJson(jsonData);

    // Notify listeners that the data has been updated
    notifyListeners();
  }
}
