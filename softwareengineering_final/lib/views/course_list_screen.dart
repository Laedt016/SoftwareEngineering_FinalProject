import 'package:flutter/material.dart';
import '../presenters/job_presenter.dart';
import '../widgets/add_fab.dart';

class CourseListScreen extends StatefulWidget {
    const CourseListScreen({super.key});

    @override
    State<CourseListScreen> createState() => _CourseListScreenState();
}

class _CourseListScreenState extends State<CourseListScreen> {
    final JobPresenter presenter = JobPresenter();
    bool _isLoading = true;

    @override
    void initState() {
        super.initState();
        _loadJobs();
    }

    Future<void> _loadJobs() async {
        await presenter.loadJobs_FromCsv('C:\\Users\\GradleTest\\Documents\\SoftwareEngineering_Final\\softwareengineering_final\\lib\\presenters\\job_presenter.dart');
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
                                    await presenter.addJob(companyName ?? '', 0.0, jobTitle.trim(), '', 0, 0.0, 0.0, '');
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
        final jobs = presenter.jobs;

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