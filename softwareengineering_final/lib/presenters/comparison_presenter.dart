// presenter/comparison_presenter.dart
import '../models/comparison_model.dart';

// DTO (Data Transfer Object) so the View doesn't touch the Model directly
class ItemDisplayData {
  final String id;
  final String title;
  final Map<String, String> attributes;
  final bool isSelected;

  ItemDisplayData({
    required this.id,
    required this.title,
    required this.attributes,
    required this.isSelected,
  });
}

// Contract the View must implement
abstract class ComparisonViewContract {
  void showLoading();
  void updateItems(List<ItemDisplayData> allItems, List<ItemDisplayData> selectedItems);
  void showError(String message);
}

class ComparisonPresenter {
  final ComparisonViewContract _view;
  final ProductRepository _repository = ProductRepository();

  List<ProductItem> _allProducts = [];
  final Set<String> _selectedIds = {};

  ComparisonPresenter(this._view);

  Future<void> loadData() async {
    _view.showLoading();
    try {
      _allProducts = await _repository.loadProductsFromCsv('assets/salaries.csv');
      _refreshView();
    } catch (e) {
      _view.showError('Failed to load CSV data.');
    }
  }

  void toggleSelection(String itemId) {
    if (_selectedIds.contains(itemId)) {
      _selectedIds.remove(itemId);
    } else if (_selectedIds.length < 3) {
      // Limit comparison to 3 items max for clean UI
      _selectedIds.add(itemId);
    }
    _refreshView();
  }

  void _refreshView() {
    final displayList = _allProducts.map((product) {
      return ItemDisplayData(
        id: product.jobTitle,
        title: product.companyName,
        isSelected: _selectedIds.contains(product.jobTitle),
        attributes: {
          'Price': '\$${product.salaryLowEst.toStringAsFixed(2)} - \$${product.salaryHighEst.toStringAsFixed(2)}',
          'Rating': '${product.companyRating} / 5.0',
          'Location': product.jobLocation,
          'Post Age': '${product.postAge} days',
          'Estimate Source': product.estimateSource,
        },
      );
    }).toList();

    final selectedList = displayList.where((item) => item.isSelected).toList();
    _view.updateItems(displayList, selectedList);
  }
}
