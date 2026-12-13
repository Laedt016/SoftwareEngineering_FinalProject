// item_contract.dart

// Simple DTO so the View never imports item_model.dart
class ItemViewData {
  final String? leading;
  final String title;
  final String subtitle;
  final String? trailing;

  ItemViewData({this.leading, required this.title, required this.subtitle, this.trailing});
}

abstract class ViewContract {
  void showLoading();
  void hideLoading();
  void displayItems(List<ItemViewData> items);
  void showError(String message);
}

abstract class PresenterContract {
  void loadItems();
}

enum SortAttribute { price, rating }

abstract class ComparisonViewContract {
  void showComparedItems(List<Map<String, String>> displayItems);
  void updateSelectedAttribute(SortAttribute attribute);
}

abstract class ComparisonPresenterContract {
  void attachView(ComparisonViewContract view);
  void detachView();
  void loadInitialData();
  void onAttributeSelected(SortAttribute attribute);
}
