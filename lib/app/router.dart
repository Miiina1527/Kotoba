import 'package:go_router/go_router.dart';

import '../features/editor/presentation/project_workspace_page.dart';
import '../features/projects/presentation/project_library_page.dart';

final kotobaRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, _) => const ProjectLibraryPage()),
    GoRoute(
      path: '/project/:projectId',
      builder: (_, state) =>
          ProjectWorkspacePage(projectId: state.pathParameters['projectId']!),
    ),
  ],
);
