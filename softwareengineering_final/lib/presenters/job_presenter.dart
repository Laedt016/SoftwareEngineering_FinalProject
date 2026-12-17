import '../models/job_model.dart';

// View Contract: Defines what the Presenter can tell the View to do
abstract class JobSearchView {
  void showLoading();
  void hideLoading();
  void updateResults(List<Map<String, String>> displayJobs);
  void showError(String message);
}

// Presenter: Mediates between Model and View
class JobSearchPresenter {
  final JobSearchView _view;
  final JobRepository _repository = JobRepository();

  JobSearchPresenter(this._view);

  Future<void> initializeCsv() async {
    _view.showLoading();
    try {
      await _repository.loadJobsFromCsv('assets/salaries.csv');
      onSearchQueryChanged(''); // Load initial full list
    } catch (e) {
      _view.showError('Failed to load CSV data.');
    } finally {
      _view.hideLoading();
    }
  }

  void onSearchQueryChanged(String query) {
    final results = _repository.searchJobs(query);
    
    // Map Model objects to primitive data so the View never touches the Model
    final viewData = results.map((job) => {
      'jobTitle': job.jobTitle,
      'companyName': job.companyName,
      'companyRating': job.companyRating.toString(),
      'salaryLowEst': job.salaryLowEst.toStringAsFixed(0),
      'salaryHighEst': job.salaryHighEst.toStringAsFixed(0),
      'postAge': job.postAge.toString(),
    }).toList();

    _view.updateResults(viewData);
  }
}
