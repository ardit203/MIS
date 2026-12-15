class Exam {
  final String subject;
  final DateTime dateTime;
  final List<String> rooms;

  Exam({
    required this.subject,
    required this.dateTime,
    required this.rooms,
  });

  bool get isPassed => dateTime.isBefore(DateTime.now());

  String get dateText {
    final d = dateTime.day.toString().padLeft(2, '0');
    final m = dateTime.month.toString().padLeft(2, '0');
    return '$d.$m.${dateTime.year}';
  }

  String get timeText {
    final h = dateTime.hour.toString().padLeft(2, '0');
    final min = dateTime.minute.toString().padLeft(2, '0');
    return '$h:$min';
  }

  String get roomsText => rooms.join(', ');

  String timeLeft() {
    final diff = dateTime.difference(DateTime.now());
    if (diff.isNegative) {
      return 'Испитот е поминат';
    }
    final days = diff.inDays;
    final hours = diff.inHours % 24;
    return '$days дена, $hours часа';
  }
}
