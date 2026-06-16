import 'package:ecommerce_app/state_module/product_model.dart';
import 'package:ecommerce_app/state_module/product_service.dart';
import 'package:flutter/material.dart';


class ProductProvider extends ChangeNotifier {
  List<Product> _products = [];
  List<Product> _filtered = [];
  List<String> _categories = [];
  String _selectedCategory = 'All';
  String _searchQuery = '';
  bool _isLoading = false;
  String? _error;

  List<Product> get products => _filtered;
  List<String> get categories => ['All', ..._categories];
  String get selectedCategory => _selectedCategory;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _products = await ApiService.fetchProducts();
      _categories = await ApiService.fetchCategories();
      _applyFilters();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  void search(String query) {
    _searchQuery = query.toLowerCase();
    _applyFilters();
    notifyListeners();
  }

  List<Product> searchProducts(String query) {
    if (query.isEmpty) return _products;
    final q = query.toLowerCase();
    return _products
        .where((p) =>
            p.title.toLowerCase().contains(q) ||
            p.category.toLowerCase().contains(q) ||
            p.description.toLowerCase().contains(q))
        .toList();
  }

  void _applyFilters() {
    List<Product> result = _products;
    if (_selectedCategory != 'All') {
      result =
          result.where((p) => p.category == _selectedCategory).toList();
    }
    if (_searchQuery.isNotEmpty) {
      result = result
          .where((p) =>
              p.title.toLowerCase().contains(_searchQuery) ||
              p.category.toLowerCase().contains(_searchQuery))
          .toList();
    }
    _filtered = result;
  }
}