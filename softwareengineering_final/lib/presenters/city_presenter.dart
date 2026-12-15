import '../models/city_model.dart';

// Implemented by the View (Flutter Widget)
abstract class GroupViewContract {
  void showLoading();
  void hideLoading();
  void showGroups(Map<String, List<JobItem>> groupedItems);
  void showError(String message);
  void navigateToDetail(String groupName, List<JobItem> items);
}

// Implemented by the Presenter
abstract class GroupPresenterContract {
  void loadAndGroupItems();
  void onGroupSelected(String groupName, List<JobItem> items);
}


class GroupPresenter implements GroupPresenterContract {
  final GroupViewContract _view;
  final JobRepository _repository;

  GroupPresenter(this._view, this._repository);

  @override
  Future<void> loadAndGroupItems() async {
    _view.showLoading();
    try {
      final jobs = await _repository.loadJobsFromCsv('assets/salaries.csv');
      
      // Group items by the 'category' attribute
      final Map<String, List<JobItem>> grouped = {};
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
  void onGroupSelected(String groupName, List<JobItem> items) {
    // Delegate navigation back to the View
    _view.navigateToDetail(groupName, items);
  }
}
