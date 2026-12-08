import '../models/job_posting.dart';

class JobPostingPresenter {
    final List<JobPosting> _jobPostings = [];

    List<JobPosting> get jobPostings => _jobPostings;

    Future<void> loadJobPostings() async {
      final fetched = await JobPosting.fetchRecipes();
      _jobPostings.clear();
      _jobPostings.addAll(fetched);
    }

    Future<void> addJobPosting(String companyName, double companyRating, String jobTitle, String jobLocation, int postAge, double salaryLowEstimate, double salaryHighEstimate, String estimateSource) async {
      await JobPosting.addJobPosting(companyName, companyRating, jobTitle, jobLocation, postAge, salaryLowEstimate, salaryHighEstimate, estimateSource);
      _jobPostings.add(JobPosting(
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