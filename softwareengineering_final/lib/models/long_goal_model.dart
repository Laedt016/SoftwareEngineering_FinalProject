import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LongGoal {
    final String goal;
    bool isCompleted;
    final DateTime? dueDate;

    LongGoal({
      required this.goal, 
      this.dueDate,
      this.isCompleted = false,
    });

    static final _firestore = FirebaseFirestore.instance;
    static final _auth = FirebaseAuth.instance;

    static Future<List<LongGoal>> fetchLongGoals() async {
      final userId = _auth.currentUser?.uid;
      if (userId == null) return [];

      final snapshot = await _firestore
        .collection('longTermGoals')
        .where('userId', isEqualTo: userId)
        .get();

      return snapshot.docs.map((doc) {
        final data = doc.data();
        return LongGoal(
          goal: data['goal'] ?? '',
          isCompleted: data['isCompleted'] ?? false,
          // 2. Safely convert Firestore Timestamp to Dart DateTime
          dueDate: data['dueDate'] != null 
              ? (data['dueDate'] as Timestamp).toDate() 
              : null,
        );
      }).toList();
    }

    static Future<void> addLongGoal(String goal, DateTime? dueDate) async {
      final userId = _auth.currentUser?.uid;
      if (userId == null) return;

      await _firestore.collection('longTermGoals').add({
        'goal': goal,
        'isCompleted': false,
        'userId': userId,
        'dueDate': dueDate != null ? Timestamp.fromDate(dueDate!) : null,
      });
    }

    
    static Future<void> updateCompletionStatus(int index, List<LongGoal> currentLongGoals) async {
      final userId = _auth.currentUser?.uid;
      if (userId == null || index < 0 || index >= currentLongGoals.length) return;

      final snapshot = await _firestore
        .collection('longTermGoals')
        .where('userId', isEqualTo: userId)
        .get();
      if (snapshot.docs.isNotEmpty) {
        final entry = snapshot.docs[index];
        final ref = _firestore.collection('longTermGoals').doc(entry.id);
        final updatedStatus = !currentLongGoals[index].isCompleted;
        await ref.update({'isCompleted': updatedStatus});
      }
    }
}