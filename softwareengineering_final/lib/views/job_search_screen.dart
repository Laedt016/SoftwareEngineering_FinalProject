import 'package:flutter/material.dart';
import '../presenters/job_presenter.dart';
import '../widgets/job_display.dart';
import '../models/job_model.dart';

class JobSearchScreen extends StatefulWidget {
  const JobSearchScreen({super.key});

  @override
  State<JobSearchScreen> createState() => _JobSearchScreenState();
}

class _JobSearchScreenState extends State<JobSearchScreen> implements JobSearchView {
  late final JobSearchPresenter _presenter;
  List<Map<String, String>> _jobs = [];
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _presenter = JobSearchPresenter(this);
    _presenter.initializeCsv(); //can be changed to initializeFirestore()
  }

  // --- JobSearchView Contract Implementations ---

  @override
  void showLoading() => setState(() => _isLoading = true);

  @override
  void hideLoading() => setState(() => _isLoading = false);

  @override
  void updateResults(List<Map<String, String>> displayJobs) {
    setState(() {
      _errorMessage = null;
      _jobs = displayJobs;
    });
  }

  @override
  void showError(String message) => setState(() => _errorMessage = message);

  // --- UI Build ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CSV Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Search',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => _presenter.onSearchQueryChanged(value),
            ),
          ),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) return const Center(child: CircularProgressIndicator());
    if (_errorMessage != null) return Center(child: Text(_errorMessage!));
    if (_jobs.isEmpty) return const Center(child: Text('No matching jobs found.'));

    return GroupDetailScreen(listName: 'Search Results', items: _jobs.map((job) => Job.fromMap(job)).toList());
    // return ListView.builder(
    //   itemCount: _jobs.length,
    //   itemBuilder: (context, index) {
    //     final job = _jobs[index];
    //     return ListTile(
    //       leading: CircleAvatar(child: Text(job['leading'] ?? '')),
    //       title: Text(job['title'] ?? ''),
    //       subtitle: Text(job['subtitle'] ?? ''),
    //       trailing: Text(job['trailing'] ?? ''),
    //     );
    //   },
    // );
  }
}
