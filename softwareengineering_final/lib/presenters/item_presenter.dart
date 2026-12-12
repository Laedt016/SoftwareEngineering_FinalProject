import '../models/item_model.dart';

// View Contract: Defines what the Presenter can tell the View to do
abstract class ItemSearchView {
  void showLoading();
  void hideLoading();
  void updateResults(List<Map<String, String>> displayItems);
  void showError(String message);
}

// Presenter: Mediates between Model and View
class ItemSearchPresenter {
  final ItemSearchView _view;
  final ItemRepository _repository = ItemRepository();

  ItemSearchPresenter(this._view);

  Future<void> initialize() async {
    _view.showLoading();
    try {
      await _repository.loadCsvData('assets/salaries.csv');
      onSearchQueryChanged(''); // Load initial full list
    } catch (e) {
      _view.showError('Failed to load CSV data.');
    } finally {
      _view.hideLoading();
    }
  }

  void onSearchQueryChanged(String query) {
    final results = _repository.searchItems(query);
    
    // Map Model objects to primitive data so the View never touches the Model
    final viewData = results.map((item) => {
      'title': item.jobTitle,
      'subtitle': item.companyName,
    }).toList();

    _view.updateResults(viewData);
  }
}
