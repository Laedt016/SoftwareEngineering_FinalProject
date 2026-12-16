import '../models/long_goal_model.dart';

class LongGoalPresenter {
    final List<LongGoal> _longGoals = [];

    List<LongGoal> get longGoals => _longGoals;

    Future<void> loadLongGoals() async {
      final fetched = await LongGoal.fetchLongGoals();
      _longGoals.clear();
      _longGoals.addAll(fetched);
    }

    Future<void> addLongGoal(String goal, DateTime? dueDate) async {
      await LongGoal.addLongGoal(goal, dueDate);
      _longGoals.add(LongGoal(goal: goal, dueDate: dueDate));
    }

    Future<void> toggleCompleted(int index) async {
      await LongGoal.updateCompletionStatus(index, _longGoals);
      _longGoals[index].isCompleted = !_longGoals[index].isCompleted;
    }

    int get totalLongGoals => _longGoals.length;

    int get completedLongGoals => 
        _longGoals.where((a) => a.isCompleted).length;

    double get completionRatio =>
        totalLongGoals == 0 ? 0 : completedLongGoals / totalLongGoals;
}