import 'package:flutter/widgets.dart';
import 'package:globalposition_home_feature/globalposition_home_feature.dart';
import 'package:go_router/go_router.dart';

GoRouter buildAppRouter() {
  return GoRouter(
    initialLocation: HomeRoute.path,
    routes: <RouteBase>[
      GoRoute(
        path: HomeRoute.path,
        builder: (BuildContext context, GoRouterState state) =>
            const HomeScreen(),
      ),
      GoRoute(
        path: RecorderRoute.path,
        builder: (BuildContext context, GoRouterState state) =>
            const RecorderScreen(),
      ),
      GoRoute(
        path: TranscriptionRoute.path,
        builder: (BuildContext context, GoRouterState state) =>
            const TranscriptionScreen(),
      ),
      GoRoute(
        path: SummarizerRoute.path,
        builder: (BuildContext context, GoRouterState state) =>
            const SummarizerScreen(),
      ),
      GoRoute(
        path: NotesRoute.path,
        builder: (BuildContext context, GoRouterState state) =>
            const NotesScreen(),
      ),
      GoRoute(
        path: EmailDraftsRoute.path,
        builder: (BuildContext context, GoRouterState state) =>
            const EmailDraftsScreen(),
      ),
    ],
  );
}
