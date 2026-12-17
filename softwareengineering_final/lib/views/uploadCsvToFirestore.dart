import 'package:flutter/services.dart' show rootBundle;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:csv/csv.dart';

Future<void> uploadCsvToFirestore() async {
  // 1. Load the CSV string from assets
  final rawCsv = await rootBundle.loadString('assets/data.csv');

  // 2. Parse the CSV into a List of Lists
   List<List<dynamic>> rows = csv.decode(rawCsv);

  if (rows.isEmpty) return;

  // 3. Extract headers from the first row
  List<String> headers = rows.first.map((e) => e.toString().trim()).toList();
  
  final firestore = FirebaseFirestore.instance;
  final collectionRef = firestore.collection('jobPostings');

  // Firestore batches are limited to 500 operations
  WriteBatch batch = firestore.batch();
  int operationCount = 0;

  // 4. Loop through data rows (skipping index 0, which is the header)
  for (int i = 1; i < rows.length; i++) {
    List<dynamic> row = rows[i];
    Map<String, dynamic> docData = {};

    // Map each column to its corresponding header
    for (int j = 0; j < headers.length; j++) {
      if (j < row.length) {
        docData[headers[j]] = row[j];
      }
    }

    // Create a new document reference with an auto-generated ID
    DocumentReference docRef = collectionRef.doc();
    batch.set(docRef, docData);
    operationCount++;

    // Commit and reset the batch if we hit the 500 limit
    if (operationCount == 500) {
      await batch.commit();
      batch = firestore.batch();
      operationCount = 0;
    }
  }

  // 5. Commit any remaining operations
  if (operationCount > 0) {
    await batch.commit();
  }
}
