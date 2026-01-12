class DeadlineRules {
  static bool isOverdue(DateTime deadline) {
    return deadline.isBefore(DateTime.now());
  }

  static bool isDueTomorrow(DateTime deadline) {
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);

    return deadline.year == tomorrow.year &&
        deadline.month == tomorrow.month &&
        deadline.day == tomorrow.day;
  }

  static bool isDueToday(DateTime deadline) {
    final now = DateTime.now();

    return deadline.year == now.year &&
        deadline.month == now.month &&
        deadline.day == now.day;
  }
}
