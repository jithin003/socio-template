class RealEstateModel {
  final String id;
  final String title;
  final String location;
  final double price;
  final String imageUrl;
  final int beds;
  final int baths;
  final int areaSqFt;

  RealEstateModel({
    required this.id,
    required this.title,
    required this.location,
    required this.price,
    required this.imageUrl,
    required this.beds,
    required this.baths,
    required this.areaSqFt,
  });
}
