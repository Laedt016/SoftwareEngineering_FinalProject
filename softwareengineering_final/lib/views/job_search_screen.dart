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
      appBar: AppBar(title: const Text('Search Job Postings')),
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

    return GroupDetailScreen(listName: 'Search Results', jobs: _jobs);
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

class GroupDetailScreen extends StatelessWidget {
  final String listName;
  final List<Map<String, String>> jobs;

  const GroupDetailScreen({
    super.key,
    required this.listName,
    required this.jobs,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: jobs.length,
        itemBuilder: (context, index) {
          final item = jobs[index];
          return ListTile(
          title: Text(item['jobTitle'] ?? '', 
          style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 2.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch, // Makes boxes full-width
              children: [
                // _buildInfoBox('Company Rating: ${item.companyName}, ★${item.companyRating}', 14),
                // const SizedBox(height: 6), // Space between boxes
                _buildInfoBox(item['companyName'] ?? '', 16, true),
                _buildInfoBox('Company Rating: ${item['companyRating'] ?? ''} ★', 14, false),
                _buildInfoBox('Salary: \$${item['salaryLowEst'] ?? ''}K - \$${item['salaryHighEst'] ?? ''}K', 14, false),
                _buildInfoBox('Posted ${item['postAge'] ?? ''} days ago', 14, false),
              ],
            ),
          ),

            // subtitle: Text('Avg Salary: ${item.salaryMedianEst.toStringAsFixed(2)}'),
          );
        },
      );
  }
Widget _buildInfoBox(String text, double fontSize, bool isBold) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(6),
    ),
    child: Text(
      text, 
      style: TextStyle(
        color: isBold ? Colors.black87 : null, // Text color
        fontSize: fontSize, 
        fontWeight: isBold ? FontWeight.bold : FontWeight.normal
      )
    ),
  );
}
}