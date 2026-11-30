
class MenuItem {
  final int id;
  final String name;
  final String category;
  final String description;
  final String price;
  final String imageUrl;
  final double rating;
  final String? badge;

  const MenuItem({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.rating,
    this.badge,
  });
}
