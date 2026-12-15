import 'package:flutter/services.dart' show rootBundle;
import 'package:csv/csv.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Job {
  final String companyName;
  final double companyRating;
  final String jobTitle;
  final String jobLocation;
  final int postAge; // Days since the job was posted or upated
  final double salaryLowEst;
  final double salaryHighEst;
  final String estimateSource;

  Job({
    required this.companyName,
    required this.companyRating,
    required this.jobTitle,
    required this.jobLocation,
    required this.postAge,
    required this.salaryLowEst,
    required this.salaryHighEst,
    required this.estimateSource,
  });
  // Calculated attribute (Getter)
  double get salaryMedianEst => (salaryLowEst + salaryHighEst) / 2;

  factory Job.fromCsvRow(List<dynamic> row) {
    return Job(
      companyName: row[0].toString(),
      companyRating: double.tryParse(row[1].toString()) ?? 0.0,
      jobTitle: row[2].toString(),
      jobLocation: row[3].toString(),
      postAge: int.tryParse(row[4].toString()) ?? 0,
      salaryLowEst: double.tryParse(row[5].toString()) ?? 0.0,
      salaryHighEst: double.tryParse(row[6].toString()) ?? 0.0,
      estimateSource: row[7].toString(),
    );
  }
}

class JobRepository {
  List<Job> _allJobs = [];

  static final _firestore = FirebaseFirestore.instance;
  static final _auth = FirebaseAuth.instance;

  
  Future<List<Job>> loadJobsFromCsv(String assetPath) async {
    final rawData = await rootBundle.loadString(assetPath);
   List<List<dynamic>> listData = csv.decode(rawData);
    
    // Skip header row (index 0) and convert remaining rows to objects
    _allJobs = listData.skip(1).map((row) => Job.fromCsvRow(row)).toList();
    return _allJobs;
  }

  // Future<void> loadCsvData(String assetPath) async {
  //   final rawData = await rootBundle.loadString(assetPath);
  //  List<List<dynamic>> listData = csv.decode(rawData);

  //   // Skip header row (index 0) and map to objects
  //   _allJobs = listData.skip(1).map((row) {
  //     return Job(
  //       companyName: row[0].toString(),
  //       companyRating: double.parse(row[1].toString()),
  //       jobTitle: row[2].toString(),
  //       jobLocation: row[3].toString(),
  //       postAge: int.parse(row[4].toString()),
  //       salaryLowEst: double.parse(row[5].toString()),
  //       salaryHighEst: double.parse(row[6].toString()),
  //       estimateSource: row[7].toString(),
  //     );
  //   }).toList();
  // }

  
    // static Future<void> updateCompletionStatus(int index, List<Job> currentJobs) async {
    //   final userId = _auth.currentUser?.uid;
    //   if (userId == null || index < 0 || index >= currentJobs.length) return;

    //   final snapshot = await _db.child('assignments/$userId').get();
    //   if (snapshot.exists) {
    //     final data = Map<String, dynamic>.from(snapshot.value as Map);
    //     final entry = data.entries.elementAt(index);
    //     final ref = _db.child('assignments/$userId/${entry.key}');
    //     final updatedStatus = !currentJobs[index].isCompleted;
    //     await ref.update({'isCompleted': updatedStatus});
    //     }
    //   }

  
  static Future<List<Job>> loadFirestoreData() async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return [];

    final snapshot = await _firestore
      .collection('jobPostings')
      // .where('title', isEqualTo: title)
      .get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      return Job(
        companyName: data['companyName'],
        companyRating: (data['companyRating'] as num).toDouble(),
        jobTitle: data['jobTitle'],
        jobLocation: data['jobLocation'],
        postAge: (data['postAge'] as num).toInt(),
        salaryLowEst: (data['salaryLowEstimate'] as num).toDouble(),
        salaryHighEst: (data['salaryHighEstimate'] as num).toDouble(),
        estimateSource: data['estimateSource'],
        );
      }).toList();
    }

  List<Job> searchJobs(String query) {
    if (query.isEmpty) return _allJobs;
    
    final lowerQuery = query.toLowerCase();
    return _allJobs.where((job) {
      return job.jobTitle.toLowerCase().contains(lowerQuery) ||
             job.companyName.toLowerCase().contains(lowerQuery);
    }).toList();
  }
}
