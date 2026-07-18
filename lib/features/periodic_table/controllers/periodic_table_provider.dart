import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:chemverse/data/models/element_model.dart';

class PeriodicTableProvider with ChangeNotifier {
  // ignore: prefer_final_fields
  List<ElementModel> _allElements =
      []; // මුල්ම දත්ත ලැයිස්තුව (Original Master Data)
  List<ElementModel> _filteredElements =
      []; // ස්ක්‍රීන් එකට පෙන්වන ලැයිස්තුව (Filtered Output)
  String _selectedCategory = "All";
  String _searchQuery = "";
  // ignore: prefer_final_fields
  bool _isLoading = false;

  // Getters
  List<ElementModel> get elements => _filteredElements;
  String get selectedCategory => _selectedCategory;
  bool get isLoading => _isLoading;

  // JSON ගොනුවෙන් මූලද්‍රව්‍ය දත්ත කියවා ගන්නා ශ්‍රිතය (Asset Loader)
  Future<void> loadElements() async {
    if (_allElements.isNotEmpty) {
      return;
    }

    _isLoading = true;
    notifyListeners();

    try {
      // 🔥 'assets/data/' වෙනුවට 'assets/json/' ලෙස නිවැරදිම Path එක ලබා දෙන ලදී:
      final String response = await rootBundle.loadString(
        'assets/json/periodic_table.json',
      );
      final List<dynamic> data = json.decode(response);

      _allElements = data
          .map((jsonItem) => ElementModel.fromJson(jsonItem))
          .toList();
      _filteredElements = _allElements;
    } catch (e) {
      debugPrint("❌ PeriodicTableProvider - Error loading elements: $e");
      _allElements = [];
      _filteredElements = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Category එක අනුව Filter කරන ශ්‍රිතය
  void filterByCategory(String categoryName) {
    _selectedCategory = categoryName;
    _applyFilterAndSearch();
  }

  // Search Field එකෙන් එන අගය පාලනය කරන ශ්‍රිතය
  void searchElements(String query) {
    _searchQuery = query.trim().toLowerCase();
    _applyFilterAndSearch();
  }

  // Filter සහ Search දෙකම එකට එකතු කර දත්ත නිවැදදිව ලබාදෙන Core Engine එක
  void _applyFilterAndSearch() {
    List<ElementModel> results = _allElements;

    // A. Category Filter එක යෙදීම (Case-insensitive matching)
    if (_selectedCategory != "All") {
      results = results.where((element) {
        final String elementCategory = element.category
            .toLowerCase()
            .replaceAll('-', ' ')
            .trim();
        final String tabCategory = _selectedCategory
            .toLowerCase()
            .replaceAll('-', ' ')
            .trim();
        return elementCategory == tabCategory;
      }).toList();
    }

    // B. Search Query එක යෙදීම (නම, සංකේතය හෝ ක්‍රමාංකය අනුව සෙවීම)
    if (_searchQuery.isNotEmpty) {
      results = results.where((element) {
        return element.name.toLowerCase().contains(_searchQuery) ||
            element.symbol.toLowerCase().contains(_searchQuery) ||
            element.atomicNumber.toString() == _searchQuery;
      }).toList();
    }

    _filteredElements = results;
    notifyListeners();
  }
}
