import '../models/short_goal_model.dart';

class ShortGoalPresenter {
    final List<ShortGoal> _shortGoals = [];

    List<ShortGoal> get shortGoals => _shortGoals;

    Future<void> loadShortGoals() async {
      final fetched = await ShortGoal.fetchShortGoals();
      _shortGoals.clear();
      _shortGoals.addAll(fetched);
    }

    Future<void> addShortGoal(String goal) async {
      await ShortGoal.addShortGoal(goal);
      _shortGoals.add(ShortGoal(goal: goal));
    }

    Future<void> toggleCompleted(int index) async {
      await ShortGoal.updateCompletionStatus(index, _shortGoals);
      _shortGoals[index].isCompleted = !_shortGoals[index].isCompleted;
    }

    int get totalShortGoals => _shortGoals.length;

    int get completedShortGoals => 
        _shortGoals.where((a) => a.isCompleted).length;

    double get completionRatio =>
        totalShortGoals == 0 ? 0 : completedShortGoals / totalShortGoals;
}