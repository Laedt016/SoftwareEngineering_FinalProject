// item_contract.dart

// Simple DTO so the View never imports item_model.dart
class ItemViewData {
  final String title;
  final String subtitle;

  ItemViewData({required this.title, required this.subtitle});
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
