/// The headings the reading history is grouped under, newest first.
enum HistorySection {
  today('Today'),
  yesterday('Yesterday'),
  thisWeek('This week'),
  earlier('Earlier');

  final String label;

  const HistorySection(this.label);

  /// Which heading a poem read at [readAt] goes under, seen from [now].
  /// Counts calendar days, not 24-hour spans: 23:59 yesterday is
  /// "Yesterday", not "Today".
  static HistorySection of(DateTime readAt, DateTime now) {
    final days = _dateOnly(now).difference(_dateOnly(readAt)).inHours / 24;
    return switch (days.round()) {
      <= 0 => today,
      1 => yesterday,
      < 7 => thisWeek,
      _ => earlier,
    };
  }

  static DateTime _dateOnly(DateTime t) => DateTime(t.year, t.month, t.day);
}
