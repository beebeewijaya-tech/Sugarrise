String _two(int n) => n.toString().padLeft(2, '0');

// fmt is for show time like 29/11 14:05
String fmt(DateTime t) => '${t.day}/${t.month} ${_two(t.hour)}:${_two(t.minute)}';
