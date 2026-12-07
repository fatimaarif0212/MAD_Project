import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Which task the Timer screen is working on (set by "Start Timer").
class TimerTaskNotifier extends Notifier<int?> {
  @override
  int? build() => null;

  void select(int? id) => state = id;
}

final timerTaskProvider =
    NotifierProvider<TimerTaskNotifier, int?>(TimerTaskNotifier.new);
