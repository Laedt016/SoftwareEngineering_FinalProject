import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ShortGoal {
    final String goal;
    bool isCompleted;
    // final DateTime? dueDate;

    ShortGoal({
      required this.goal, 
      // required this.dueDate,
      this.isCompleted = false,
    });

    static final _firestore = FirebaseFirestore.instance;
    static final _auth = FirebaseAuth.instance;

    static Future<List<ShortGoal>> fetchShortGoals() async {
      final userId = _auth.currentUser?.uid;
      if (userId == null) return [];

      final snapshot = await _firestore
        .collection('shortTermGoals')
        .where('userId', isEqualTo: userId)
        .get();

      return snapshot.docs.map((doc) {
        final data = doc.data();
        return ShortGoal(
          goal: data['goal'],
          isCompleted: data['isCompleted'],
        );
      }).toList();
    }

    static Future<void> addShortGoal(String goal) async {
      final userId = _auth.currentUser?.uid;
      if (userId == null) return;

      await _firestore.collection('shortTermGoals').add({
        'goal': goal,
        'isCompleted': false,
        'userId': userId,
      });
    }

    
    static Future<void> updateCompletionStatus(int index, List<ShortGoal> currentShortGoals) async {
      final userId = _auth.currentUser?.uid;
      if (userId == null || index < 0 || index >= currentShortGoals.length) return;

      final snapshot = await _firestore
        .collection('shortTermGoals')
        .where('userId', isEqualTo: userId)
        .get();
      if (snapshot.docs.isNotEmpty) {
        final entry = snapshot.docs[index];
        final ref = _firestore.collection('shortTermGoals').doc(entry.id);
        final updatedStatus = !currentShortGoals[index].isCompleted;
        await ref.update({'isCompleted': updatedStatus});
      }
    }
}