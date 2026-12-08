import '../models/job.dart';

class JobPresenter {
    final List<Job> _jobs = [];

    List<Job> get jobs => _jobs;

    Future<void> loadJobs() async {
      final fetched = await Job.fetchJobs_fromFirestore();
      _jobs.clear();
      _jobs.addAll(fetched);
    }

    Future<void> addJob(String companyName, double companyRating, String jobTitle, String jobLocation, int postAge, double salaryLowEstimate, double salaryHighEstimate, String estimateSource) async {
      await Job.addJob_toFirestore(companyName, companyRating, jobTitle, jobLocation, postAge, salaryLowEstimate, salaryHighEstimate, estimateSource);
      _jobs.add(Job(
        companyName: companyName,
        companyRating: companyRating,
        estimateSource: estimateSource,
        jobLocation: jobLocation,
        jobTitle: jobTitle,
        postAge: postAge,
        salaryLowEst: salaryLowEstimate,
        salaryHighEst: salaryHighEstimate,
      ));
    }
}