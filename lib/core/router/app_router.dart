import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../features/budget/presentation/budget_page.dart';
import '../../features/home/presentation/home_page.dart';
import '../../features/invitations/presentation/invitations_page.dart';
import '../../features/login/presentation/forgot_password_page.dart';
import '../../features/login/presentation/login_page.dart';
import '../../features/login/presentation/sign_up_page.dart';
import '../../features/onboarding/presentation/onboarding_page.dart';
import '../../features/onboarding_questionnaire/presentation/event_setup_screens.dart';
import '../../features/onboarding_questionnaire/presentation/location_screen.dart';
import '../../features/onboarding_questionnaire/presentation/name_question_screen.dart';
import '../../features/onboarding_questionnaire/presentation/partner_screen.dart';
import '../../features/prestataires/presentation/prestataires_page.dart';
import '../../features/splash/presentation/splash_page.dart';
import '../../features/taches/presentation/taches_page.dart';
import '../../features/welcome/presentation/welcome_screen.dart';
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
          return const SplashScreen();
        },
      ),
      GoRoute(
        name: AppRoutes.onboarding.name,
        path: AppRoutes.onboarding.path,
        builder: (BuildContext context, GoRouterState state) {
          return const OnboardingScreen();
        },
      ),
      GoRoute(
        name: AppRoutes.login.name,
        path: AppRoutes.login.path,
        builder: (BuildContext context, GoRouterState state) {
          return const LoginPage();
        },
      ),
      GoRoute(
        name: AppRoutes.forgotPassword.name,
        path: AppRoutes.forgotPassword.path,
        builder: (BuildContext context, GoRouterState state) {
          return const ForgotPasswordScreen();
        },
      ),
      GoRoute(
        name: AppRoutes.signUp.name,
        path: AppRoutes.signUp.path,
        builder: (BuildContext context, GoRouterState state) {
          return const SignUpScreen();
        },
      ),
      GoRoute(
        name: AppRoutes.welcome.name,
        path: AppRoutes.welcome.path,
        builder: (BuildContext context, GoRouterState state) {
          return const WelcomeScreen();
        },
      ),
      GoRoute(
        name: AppRoutes.nameQuestion.name,
        path: AppRoutes.nameQuestion.path,
        builder: (BuildContext context, GoRouterState state) {
          return const NameQuestionScreen();
        },
      ),
      GoRoute(
        name: AppRoutes.partner.name,
        path: AppRoutes.partner.path,
        builder: (BuildContext context, GoRouterState state) {
          return const PartnerScreen();
        },
      ),
      GoRoute(
        name: AppRoutes.location.name,
        path: AppRoutes.location.path,
        builder: (BuildContext context, GoRouterState state) {
          return const LocationScreen();
        },
      ),
      GoRoute(
        name: AppRoutes.eventDate.name,
        path: AppRoutes.eventDate.path,
        builder: (BuildContext context, GoRouterState state) {
          return const EventDateScreen();
        },
      ),
      GoRoute(
        name: AppRoutes.eventBudget.name,
        path: AppRoutes.eventBudget.path,
        builder: (BuildContext context, GoRouterState state) {
          return const EventBudgetScreen();
        },
      ),
      GoRoute(
        name: AppRoutes.guestCount.name,
        path: AppRoutes.guestCount.path,
        builder: (BuildContext context, GoRouterState state) {
          return const GuestCountScreen();
        },
      ),
      GoRoute(
        name: AppRoutes.vendorSelection.name,
        path: AppRoutes.vendorSelection.path,
        builder: (BuildContext context, GoRouterState state) {
          return const VendorSelectionScreen();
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
