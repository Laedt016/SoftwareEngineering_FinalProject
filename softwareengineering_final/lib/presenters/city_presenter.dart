import '../models/comparison_model.dart';

// Implemented by the View (Flutter Widget)
abstract class GroupViewContract {
  void showLoading();
  void hideLoading();
  void showGroups(Map<String, List<ProductItem>> groupedItems);
  void showError(String message);
  void navigateToDetail(String groupName, List<ProductItem> items);
}

// Implemented by the Presenter
abstract class GroupPresenterContract {
  void loadAndGroupItems();
  void onGroupSelected(String groupName, List<ProductItem> items);
}


class GroupPresenter implements GroupPresenterContract {
  final GroupViewContract _view;
  final ProductRepository _repository;

  GroupPresenter(this._view, this._repository);

  @override
  Future<void> loadAndGroupItems() async {
    _view.showLoading();
    try {
      final jobs = await _repository.loadProductsFromCsv('assets/salaries.csv');
      
      // Group items by the 'category' attribute
      final Map<String, List<ProductItem>> grouped = {};
      for (var job in jobs) {
        grouped.putIfAbsent(job.jobLocation, () => []).add(job);
      }

      _view.hideLoading();
      _view.showGroups(grouped);
    } catch (e) {
      _view.hideLoading();
      _view.showError('Failed to load CSV data: $e');
    }
  }

  @override
  void onGroupSelected(String groupName, List<ProductItem> items) {
    // Delegate navigation back to the View
    _view.navigateToDetail(groupName, items);
  }
}
