sealed class AppRoutes {
  static const splash = _Route(name: 'splash', path: '/splash');
  static const onboarding = _Route(name: 'onboarding', path: '/onboarding');
  static const login = _Route(name: 'login', path: '/login');
  static const forgotPassword =
      _Route(name: 'forgotPassword', path: '/forgot-password');
  static const signUp = _Route(name: 'signUp', path: '/sign-up');
  static const welcome = _Route(name: 'welcome', path: '/welcome');
  static const nameQuestion =
      _Route(name: 'nameQuestion', path: '/name-question');
  static const partner = _Route(name: 'partner', path: '/partner');
  static const location = _Route(name: 'location', path: '/location');
  static const eventDate = _Route(name: 'eventDate', path: '/event-date');
  static const eventBudget =
      _Route(name: 'eventBudget', path: '/event-budget');
  static const guestCount = _Route(name: 'guestCount', path: '/guest-count');
  static const vendorSelection =
      _Route(name: 'vendorSelection', path: '/vendor-selection');
  static const home = _Route(name: 'home', path: '/');
  static const prestataires = _Route(name: 'prestataires', path: '/prestataires');
  static const invitations = _Route(name: 'invitations', path: '/invitations');
  static const taches = _Route(name: 'taches', path: '/taches');
  static const budget = _Route(name: 'budget', path: '/budget');
}

class _Route {
  const _Route({required this.name, required this.path});

  final String name;
  final String path;
}
