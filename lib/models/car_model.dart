class Car {
  final String id;
  final String name;
  final String category;
  final String imageUrl;
  final int seats;
  final String transmission;
  final String fuel;
  final double pricePerDay;
  final double rating;
  final List<String> features;

  Car({
    required this.id,
    required this.name,
    required this.category,
    required this.imageUrl,
    required this.seats,
    required this.transmission,
    required this.fuel,
    required this.pricePerDay,
    required this.rating,
    required this.features, required String specs,
  });
}
