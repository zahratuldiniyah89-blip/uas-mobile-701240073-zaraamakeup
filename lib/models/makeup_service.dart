class MakeupService {
  final int id;
  final String name;
  final String category;
  final int price;
  final String description;
  final String imageUrl;
  final double rating;
  final bool isAvailable;

  const MakeupService({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.description,
    required this.imageUrl,
    this.rating = 4.8,
    this.isAvailable = true,
  });

  factory MakeupService.fromJson(Map<String, dynamic> json) {
    return MakeupService(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] ?? 'Paket Makeup').toString(),
      category: (json['category'] ?? 'Makeup').toString(),
      price: (json['price'] as num?)?.toInt() ?? 0,
      description: (json['description'] ?? '').toString(),
      imageUrl: (json['imageUrl'] ?? '').toString(),
      rating: (json['rating'] as num?)?.toDouble() ?? 4.8,
      isAvailable: json['isAvailable'] != false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'price': price,
        'description': description,
        'imageUrl': imageUrl,
        'rating': rating,
        'isAvailable': isAvailable,
      };
}
