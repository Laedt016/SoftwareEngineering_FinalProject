import 'package:flutter/services.dart' show rootBundle;
import 'package:csv/csv.dart';

class Product {
  final String companyName;
  final double companyRating;
  final String jobTitle;
  final String jobLocation;
  final int postAge; // Days since the job was posted or upated
  final double salaryLowEst;
  final double salaryHighEst;
  final String estimateSource;

  Product({
    required this.companyName,
    required this.companyRating,
    required this.jobTitle,
    required this.jobLocation,
    required this.postAge,
    required this.salaryLowEst,
    required this.salaryHighEst,
    required this.estimateSource,
  });

  factory Product.fromCsvRow(List<dynamic> row) {
    return Product(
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

class ProductRepository {
  Future<List<Product>> fetchProductsFromCsv() async {
    final rawData = await rootBundle.loadString('assets/salaries.csv');
   final List<List<dynamic>> listData = csv.decode(rawData);

    // Skip the header row (index 0) and map rows to Product objects
    return listData.skip(1).map((row) => Product.fromCsvRow(row)).toList();
  }
}
