import '../models/comparing_model.dart';

// 1. The Contract: Defines what the Presenter can tell the View to do
abstract class ComparisonViewContract {
  void showLoading(bool isLoading);
  void updateProductList(List<Product> products);
  void showError(String message);
}

enum SortAttribute { companyName, companyRating, jobTitle, jobLocation, postAge, salaryLowEst, salaryHighEst }

// 2. The Presenter: Coordinates Model and View
class ComparisonPresenter {
  final ComparisonViewContract _view;
  final ProductRepository _repository;
  List<Product> _products = [];
  SortAttribute _currentSort = SortAttribute.jobLocation;
  bool _isAscending = true;

  ComparisonPresenter(this._view, this._repository);

  Future<void> loadData() async {
    _view.showLoading(true);
    try {
      _products = await _repository.fetchProductsFromCsv();
      _sortProducts();
      _view.updateProductList(_products);
    } catch (e) {
      _view.showError("Failed to load CSV data: $e");
    } finally {
      _view.showLoading(false);
    }
  }

  void onAttributeSelected(SortAttribute attribute) {
    if (_currentSort == attribute) {
      // Toggle sort direction if the same attribute is clicked again
      _isAscending = !_isAscending;
    } else {
      _currentSort = attribute;
      _isAscending = true;
    }
    _sortProducts();
    _view.updateProductList(_products);
  }

  void _sortProducts() {
    _products.sort((a, b) {
      int comparison;
      switch (_currentSort) {
        case SortAttribute.companyName:
          comparison = a.companyName.compareTo(b.companyName);
          break;
        case SortAttribute.companyRating:
          comparison = a.companyRating.compareTo(b.companyRating);
          break;
        case SortAttribute.jobTitle:
          comparison = a.jobTitle.compareTo(b.jobTitle);
          break;
        case SortAttribute.jobLocation:
          comparison = a.jobLocation.compareTo(b.jobLocation);
          break;
        case SortAttribute.postAge:
          comparison = a.postAge.compareTo(b.postAge);
          break;
        case SortAttribute.salaryLowEst:
          comparison = a.salaryLowEst.compareTo(b.salaryLowEst);
          break;
        case SortAttribute.salaryHighEst:
          comparison = a.salaryHighEst.compareTo(b.salaryHighEst);
          break;
      }
      return _isAscending ? comparison : -comparison;
    });
  }
}
