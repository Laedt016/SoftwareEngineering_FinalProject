import 'package:flutter/material.dart';
import '../presenters/job_posting_presenter.dart';
import '../widgets/add_fab.dart';

class CourseListScreen extends StatefulWidget {
    const CourseListScreen({super.key});

    @override
    State<CourseListScreen> createState() => _CourseListScreenState();
}

class _CourseListScreenState extends State<CourseListScreen> {
    final JobPostingPresenter presenter = JobPostingPresenter();
    bool _isLoading = true;

    @override
    void initState() {
        super.initState();
        _loadJobPostings();
    }

    Future<void> _loadJobPostings() async {
        await presenter.loadJobPostings();
        setState(() => _isLoading = false);
    }

    void _showAddCourseDialog() {
        String jobTitle = '';
        String? companyName;
        showDialog(
            context: context,
            builder: (context) {
                return AlertDialog(
                    title: const Text('Add Job Posting'),
                    content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                            TextField(
                                decoration: const InputDecoration(labelText: 'Job Title'),
                                onChanged: (value) => jobTitle = value,
                            ),
                            TextField(
                                decoration: const InputDecoration(labelText: 'Company Name'),
                                onChanged: (value) => companyName = value,
                            ),
                        ],
                    ),
                    actions: [
                        TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                        ),
                        TextButton(
                            onPressed: () async {
                                if(jobTitle.trim().isNotEmpty) {
                                    await presenter.addJobPosting(companyName ?? '', 0.0, jobTitle.trim(), '', 0, 0.0, 0.0, '');
                                    setState(() {});
                                    Navigator.pop(context);
                                }
                            },
                            child: const Text('Add'),
                        ),
                    ],
                );
            },
        );
    }

    @override
    Widget build (BuildContext context) {
        final jobs = presenter.jobPostings;

        return Scaffold(
            appBar: AppBar(title: const Text('Jobs')),
            body: 
                _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ListView.builder(
                      itemCount: jobs.length,
                      itemBuilder: (context, index) {
                          final job = jobs[index];
                          return ListTile(
                              title: Text(job.jobTitle),
                              subtitle: Text(job.companyName),
                          );
                      },
                  ),
            floatingActionButton: AddFAB(onPressed: _showAddCourseDialog),
        );
    }
}