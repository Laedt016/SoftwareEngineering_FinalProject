// import '../models/job.dart';
// import 'dart:io';
// import 'package:csv/csv.dart';

// class JobPresenter {
//     final List<Job> _jobs = [];

//     List<Job> get jobs => _jobs;

//     Future<void> loadJobs_fromFirestore() async {
//       final fetched = await Job.fetchJobs_fromFirestore();
//       _jobs.clear();
//       _jobs.addAll(fetched);
//     }

    
// Future<List<Job>> loadJobs_FromCsv(String filePath) async {
//   // 1. Read the file content
//   final csvString = await File(filePath).readAsString();

//   // 2. Parse CSV string into a 2D list of rows and columns
//   final List<List<dynamic>> rows = csv.decode(csvString);

//   // 3. Skip the header row (index 0) and convert each row into a Job object
//   return rows
//       .skip(1)
//       .map((row) => Job.fetchJobs_fromCsv(row))
//       .toList();
// }

//     Future<void> addJob(String companyName, double companyRating, String jobTitle, String jobLocation, int postAge, double salaryLowEstimate, double salaryHighEstimate, String estimateSource) async {
//       await Job.addJob_toFirestore(companyName, companyRating, jobTitle, jobLocation, postAge, salaryLowEstimate, salaryHighEstimate, estimateSource);
//       _jobs.add(Job(
//         companyName: companyName,
//         companyRating: companyRating,
//         estimateSource: estimateSource,
//         jobLocation: jobLocation,
//         jobTitle: jobTitle,
//         postAge: postAge,
//         salaryLowEst: salaryLowEstimate,
//         salaryHighEst: salaryHighEstimate,
//       ));
//     }
// }