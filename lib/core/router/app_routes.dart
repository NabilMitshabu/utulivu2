sealed class AppRoutes {
  static const splash = _Route(name: 'splash', path: '/splash');
  static const login = _Route(name: 'login', path: '/login');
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
