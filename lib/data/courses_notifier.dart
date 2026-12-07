import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'sample_data.dart';

class CoursesNotifier extends Notifier<List<String>> {
  @override
  List<String> build() => [for (final c in sampleCourses) c.$1];

  void add(String name) {
    state = [...state, name];
  }
}

final coursesProvider =
    NotifierProvider<CoursesNotifier, List<String>>(CoursesNotifier.new);
