import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class JobPosting {
  final String companyName;
  final double companyRating;
  final String jobTitle;
  final String jobLocation;
  final int postAge; // Days since the job was posted or upated
  final double salaryLowEst;
  final double salaryHighEst;
  final String estimateSource;

  

  JobPosting({
    required this.companyName, 
    required this.companyRating, 
    required this.jobTitle, 
    required this.jobLocation, 
    required this.postAge, 
    required this.salaryLowEst, 
    required this.salaryHighEst, 
    required this.estimateSource
    });

  static final _firestore = FirebaseFirestore.instance;
  static final _auth = FirebaseAuth.instance;


  static Future<List<JobPosting>> fetchRecipes() async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return [];

    final snapshot = await _firestore
      .collection('jobPostings')
      // .where('title', isEqualTo: title)
      .get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      return JobPosting(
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

    static Future<void> addJobPosting(String companyName, double companyRating, String jobTitle, String jobLocation, int postAge, double salaryLowEst, double salaryHighEst, String estimateSource) async {

      final newRef = _firestore.collection('jobPostings').doc();
      await newRef.set({
        'companyName': companyName,
        'companyRating': companyRating,
        'jobTitle': jobTitle,
        'jobLocation': jobLocation,
        'postAge': postAge,
        'salaryLowEstimate': salaryLowEst,
        'salaryHighEstimate': salaryHighEst,
        'estimateSource': estimateSource,
      });
    }
}