class DailyTask {
  final String id;
  final String title;
  final String description;
  final int xpReward;
  final String icon;
  bool isCompleted;
  bool isClaimed;

  DailyTask({
    required this.id,
    required this.title,
    required this.description,
    required this.xpReward,
    required this.icon,
    this.isCompleted = false,
    this.isClaimed = false,
  });
}
