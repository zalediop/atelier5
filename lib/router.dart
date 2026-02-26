import 'package:go_router/go_router.dart';

import 'screens/list_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/form_screen.dart';
import 'models/post.dart';

final router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const ListScreen()),
    GoRoute(
      path: '/detail/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return DetailScreen(id: id);
      },
    ),
    GoRoute(
      path: '/form',
      builder: (context, state) {
        final post = state.extra as Post?;
        return FormScreen(post: post);
      },
    ),
  ],
);