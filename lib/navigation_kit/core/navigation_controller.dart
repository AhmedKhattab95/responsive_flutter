import 'package:flutter/foundation.dart';

class IndexedNavigationController extends ChangeNotifier {
  int _selectedIndex;
  String? _selectedItemId;

  IndexedNavigationController({int initialIndex = 0}) : _selectedIndex = initialIndex;

  int get selectedIndex => _selectedIndex;

  String? get selectedItemId => _selectedItemId;

  void navigateToIndex(int index) {
    if (_selectedIndex != index) {
      _selectedIndex = index;
      _selectedItemId = null;
      notifyListeners();
    }
  }

  void selectItem(String itemId) {
    if (_selectedItemId != itemId) {
      _selectedItemId = itemId;
      notifyListeners();
    }
  }

  void clearSelection() {
    if (_selectedItemId != null) {
      _selectedItemId = null;
      notifyListeners();
    }
  }
}
