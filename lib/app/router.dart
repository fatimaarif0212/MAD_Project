import 'package:go_router/go_router.dart';

import '../presentation/screens/courses_screen.dart';
import '../presentation/screens/home_screen.dart';
import '../presentation/screens/journal_screen.dart';
import '../presentation/screens/login_screen.dart';
import '../presentation/screens/more_screen.dart';
import '../presentation/screens/settings_screen.dart';
import '../presentation/screens/signup_screen.dart';
import '../presentation/screens/stats_screen.dart';
import '../presentation/screens/streak_screen.dart';
import '../presentation/screens/task_detail_screen.dart';
import '../presentation/screens/task_form_screen.dart';
import '../presentation/screens/timer_screen.dart';
import '../presentation/screens/welcome_screen.dart';
import '../presentation/widgets/main_shell.dart';

final appRouter = GoRouter(
  initialLocation: '/welcome',
  routes: [
    // Bottom bar wali 5 screens
    StatefulShellRoute.indexedStack(
      builder: (c, s, shell) => MainShell(shell: shell),
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(path: '/home', builder: (c, s) => const HomeScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/courses', builder: (c, s) => const CoursesScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/timer', builder: (c, s) => const TimerScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/stats', builder: (c, s) => const StatsScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/more', builder: (c, s) => const MoreScreen()),
        ]),
      ],
    ),
    // Bina bottom bar wali screens
    GoRoute(path: '/welcome', builder: (c, s) => const WelcomeScreen()),
    GoRoute(path: '/login', builder: (c, s) => const LoginScreen()),
    GoRoute(path: '/signup', builder: (c, s) => const SignupScreen()),
    // id in the path => every card opens ITS OWN task
    GoRoute(
      path: '/task/:id',
      builder: (c, s) => TaskDetailScreen(
        id: int.tryParse(s.pathParameters['id'] ?? '') ?? -1,
      ),
    ),
    // extra: task id (int) => Edit mode, warna Add mode
    GoRoute(
      path: '/task-form',
      builder: (c, s) => TaskFormScreen(taskId: s.extra is int ? s.extra as int : null),
    ),
    GoRoute(path: '/streak', builder: (c, s) => const StreakScreen()),
    GoRoute(path: '/journal', builder: (c, s) => const JournalScreen()),
    GoRoute(path: '/settings', builder: (c, s) => const SettingsScreen()),
  ],
);
