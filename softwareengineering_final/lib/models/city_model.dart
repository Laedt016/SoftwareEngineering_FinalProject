import 'package:collection/collection.dart';
import 'job_model.dart';

class City {
  final List<Job> jobs;

  City({required this.jobs});

  // Calculated attribute (Getter)
  double get averagePrice => jobs.isEmpty ? 0.0 : jobs.map((j) => j.salaryMedianEst).average;

}