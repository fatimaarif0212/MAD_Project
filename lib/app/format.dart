// Tiny date helpers (no extra package needed).
const _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

/// "Mon"
String shortDay(DateTime d) => _days[d.weekday - 1];

/// "9 AM" / "5:30 PM"
String timeLabel(DateTime d) {
  final h = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final m = d.minute == 0 ? '' : ':${d.minute.toString().padLeft(2, '0')}';
  return '$h$m ${d.hour < 12 ? 'AM' : 'PM'}';
}

/// "Mon 9 AM"
String dueShort(DateTime d) => '${shortDay(d)} ${timeLabel(d)}';

/// "Mon, 24 Nov - 9 AM"
String dueLong(DateTime d) =>
    '${shortDay(d)}, ${d.day} ${_months[d.month - 1]} - ${timeLabel(d)}';

/// "12 Nov"
String dayMonth(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')} ${_months[d.month - 1]}';
