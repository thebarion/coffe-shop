import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../data/mock_data.dart';

class MenuProvider extends ChangeNotifier {
  final List<Product> _allProducts = mockProducts;
  
  String _searchQuery = '';
  String _selectedCategory = 'tropical_springs';

  // Configurable category order — campaigns can reorder without code changes
  static const List<Map<String, String>> categories = [
    {'id': 'tropical_springs', 'label': 'Tropical Springs'},
    {'id': 'all', 'label': 'All'},
    {'id': 'coffee', 'label': 'Coffee'},
    {'id': 'drinks', 'label': 'Drinks'},
    {'id': 'bakery', 'label': 'Bakery'},
    {'id': 'food', 'label': 'Food'},
    {'id': 'breakfast', 'label': 'Breakfast'},
  ];

  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  
  List<Product> get filteredProducts {
    return _allProducts.where((p) {
      final matchesSearch = p.name.toLowerCase().contains(_searchQuery) ||
                            p.description.toLowerCase().contains(_searchQuery);
      final matchesCategory = _selectedCategory == 'all' || p.categoryId == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }
  
  void setSearch(String query) {
    _searchQuery = query.toLowerCase();
    notifyListeners();
  }
  
  void setCategory(String categoryId) {
    _selectedCategory = categoryId;
    notifyListeners();
  }
}
