// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'dart:io';
// import 'package:csv/csv.dart';
// import 'package:flutter/services.dart' show rootBundle;


// class Job {
//   final String companyName;
//   final double companyRating;
//   final String jobTitle;
//   final String jobLocation;
//   final int postAge; // Days since the job was posted or upated
//   final double salaryLowEst;
//   final double salaryHighEst;
//   final String estimateSource;

  

//   Job({
//     required this.companyName, 
//     required this.companyRating, 
//     required this.jobTitle, 
//     required this.jobLocation, 
//     required this.postAge, 
//     required this.salaryLowEst, 
//     required this.salaryHighEst, 
//     required this.estimateSource
//     });

//   static final _firestore = FirebaseFirestore.instance;
//   static final _auth = FirebaseAuth.instance;


//   Future<List<Job>> loadJobsFromCsv(String filePath) async {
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

//   // Factory constructor to initialize the object from a parsed CSV row
//   factory Job.fetchJobs_fromCsv(List<dynamic> row) { // the index is the column
//     return Job(
//       companyName: row[0].toString(),
//       companyRating: double.tryParse(row[1].toString()) ?? 0,
//       jobTitle: row[2].toString(),
//       jobLocation: row[3].toString(),
//       postAge: int.tryParse(row[4].toString()) ?? 0,
//       salaryLowEst: double.tryParse(row[5].toString()) ?? 0,
//       salaryHighEst: double.tryParse(row[6].toString()) ?? 0,
//       estimateSource: row[7].toString(),
//     );
//   }
  
//   static Future<List<Job>> fetchJobs_fromFirestore() async {
//     final userId = _auth.currentUser?.uid;
//     if (userId == null) return [];

//     final snapshot = await _firestore
//       .collection('jobPostings')
//       // .where('title', isEqualTo: title)
//       .get();

//     return snapshot.docs.map((doc) {
//       final data = doc.data();
//       return Job(
//         companyName: data['companyName'],
//         companyRating: (data['companyRating'] as num).toDouble(),
//         jobTitle: data['jobTitle'],
//         jobLocation: data['jobLocation'],
//         postAge: (data['postAge'] as num).toInt(),
//         salaryLowEst: (data['salaryLowEstimate'] as num).toDouble(),
//         salaryHighEst: (data['salaryHighEstimate'] as num).toDouble(),
//         estimateSource: data['estimateSource'],
//         );
//       }).toList();
//     }

//     static Future<void> addJob_toFirestore(String companyName, double companyRating, String jobTitle, String jobLocation, int postAge, double salaryLowEst, double salaryHighEst, String estimateSource) async {

//       final newRef = _firestore.collection('jobPostings').doc();
//       await newRef.set({
//         'companyName': companyName,
//         'companyRating': companyRating,
//         'jobTitle': jobTitle,
//         'jobLocation': jobLocation,
//         'postAge': postAge,
//         'salaryLowEstimate': salaryLowEst,
//         'salaryHighEstimate': salaryHighEst,
//         'estimateSource': estimateSource,
//       });
//     }
    
// }


// class ItemRepository {
//   Future<List<Job>> fetchItemsFromCsv(String assetPath) async {
//     final rawData = await rootBundle.loadString(assetPath);
//    List<List<dynamic>> listData = csv.decode(rawData);

//     // Skip the header row (index 0) and map remaining rows to Job objects
//     return listData.skip(1).map((row) => Job.fetchJobs_fromCsv(row)).toList();
//   }
// }