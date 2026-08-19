class ServiceProvider {
  final String name;
  final String service;
  final String rating;
  final String imageUrl;
  final bool isFavorite;

  const ServiceProvider({
    required this.name,
    required this.service,
    required this.rating,
    required this.imageUrl,
    required this.isFavorite,
  });
}
