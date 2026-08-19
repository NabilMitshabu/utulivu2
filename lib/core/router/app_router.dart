import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../features/budget/presentation/budget_page.dart';
import '../../features/home/presentation/home_page.dart';
import '../../features/invitations/presentation/invitations_page.dart';
import '../../features/login/presentation/login_page.dart';
import '../../features/prestataires/presentation/prestataires_page.dart';
import '../../features/splash/presentation/splash_page.dart';
import '../../features/taches/presentation/taches_page.dart';
import '../widgets/app_shell.dart';
import 'app_routes.dart';

sealed class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash.path,
    routes: <RouteBase>[
      GoRoute(
        name: AppRoutes.splash.name,
        path: AppRoutes.splash.path,
        builder: (BuildContext context, GoRouterState state) {
          return const SplashPage();
        },
      ),
      GoRoute(
        name: AppRoutes.login.name,
        path: AppRoutes.login.path,
        builder: (BuildContext context, GoRouterState state) {
          return const LoginPage();
        },
      ),
      ShellRoute(
        builder: (BuildContext context, GoRouterState state, Widget child) {
          return AppShell(child: child);
        },
        routes: <RouteBase>[
          GoRoute(
            name: AppRoutes.home.name,
            path: AppRoutes.home.path,
            builder: (BuildContext context, GoRouterState state) {
              return const HomePage();
            },
          ),
          GoRoute(
            name: AppRoutes.prestataires.name,
            path: AppRoutes.prestataires.path,
            builder: (BuildContext context, GoRouterState state) {
              return const PrestatairesPage();
            },
          ),
          GoRoute(
            name: AppRoutes.invitations.name,
            path: AppRoutes.invitations.path,
            builder: (BuildContext context, GoRouterState state) {
              return const InvitationsPage();
            },
          ),
          GoRoute(
            name: AppRoutes.taches.name,
            path: AppRoutes.taches.path,
            builder: (BuildContext context, GoRouterState state) {
              return const TachesPage();
            },
          ),
          GoRoute(
            name: AppRoutes.budget.name,
            path: AppRoutes.budget.path,
            builder: (BuildContext context, GoRouterState state) {
              return const BudgetPage();
            },
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) {
      return _RouterErrorPage(error: state.error);
    },
  );
}

class _RouterErrorPage extends StatelessWidget {
  const _RouterErrorPage({this.error});

  final Object? error;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Center(
        child: Text('Navigation error: ${error ?? 'unknown'}'),
      ),
    );
  }
}
