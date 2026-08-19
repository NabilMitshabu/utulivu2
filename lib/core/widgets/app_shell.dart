import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../router/app_routes.dart';
import 'custom_bottom_nav.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.child});

  final Widget child;

  static int _calculateIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.toString();

    if (location.startsWith('/prestataires')) return 1;
    if (location.startsWith('/invitations')) return 2;
    if (location.startsWith('/taches')) return 3;
    if (location.startsWith('/budget')) return 4;

    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final int currentIndex = _calculateIndex(context);

    return Scaffold(
      body: child,
      bottomNavigationBar: CustomBottomNav(
        currentIndex: currentIndex,
        onTap: (index) {
          switch (index) {
            case 0:
              context.go(AppRoutes.home.path);
              break;
            case 1:
              context.go(AppRoutes.prestataires.path);
              break;
            case 2:
              context.go(AppRoutes.invitations.path);
              break;
            case 3:
              context.go(AppRoutes.taches.path);
              break;
            case 4:
              context.go(AppRoutes.budget.path);
              break;
          }
        },
      ),
    );
  }
}
