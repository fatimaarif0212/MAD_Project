import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/format.dart';
import 'sample_data.dart';

/// Each entry is (date, title).
class JournalNotifier extends Notifier<List<(String, String)>> {
  @override
  List<(String, String)> build() => [...sampleJournal];

  void add(String title) {
    state = [(dayMonth(DateTime.now()), title), ...state];
  }
}

final journalProvider =
    NotifierProvider<JournalNotifier, List<(String, String)>>(JournalNotifier.new);
