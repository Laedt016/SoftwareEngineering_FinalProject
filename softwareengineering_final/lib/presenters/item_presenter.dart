
import 'package:softwareengineering_final/models/job.dart';
import 'contracts.dart';

class ItemPresenter implements PresenterContract {
  final ViewContract _view;
  final ItemRepository _repository;

  ItemPresenter(this._view, this._repository);

  @override
  Future<void> loadItems() async {
    _view.showLoading();
    try {
      // 1. Fetch data from Model
      final List<Job> jobs = await _repository.fetchItemsFromCsv('assets/salaries.csv');

      // 2. Transform Model objects into View-safe DTOs
      final viewDataList = jobs.map((job) {
        return ItemViewData(
          title: '${job.companyName} (#${job.jobTitle})',
          subtitle: job.jobLocation,
        );
      }).toList();

      // 3. Pass formatted data to View
      _view.hideLoading();
      _view.displayItems(viewDataList);
    } catch (e) {
      _view.hideLoading();
      _view.showError('Failed to load CSV data: $e');
    }
  }
}
