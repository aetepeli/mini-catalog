class Product {
  final int id;
  final String name;
  final String tagline;
  final double price;
  final String image;
  final String description;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.price,
    required this.image,
    required this.description,
    required this.specs,
  });

  String get formattedPrice {
    return price % 1 == 0
        ? '\$${price.toStringAsFixed(0)}'
        : '\$${price.toStringAsFixed(2)}';
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    final rawPrice = json['price'];
    final double parsedPrice = rawPrice is num
        ? rawPrice.toDouble()
        : double.tryParse(
                rawPrice.toString().replaceAll(RegExp(r'[^0-9.]'), ''),
              ) ??
              0.0;

    // Görsel
    String parsedImage = '';
    if (json['image'] is String && (json['image'] as String).isNotEmpty) {
      parsedImage = json['image'] as String;
    } else if (json['thumbnail'] is String &&
        (json['thumbnail'] as String).isNotEmpty) {
      parsedImage = json['thumbnail'] as String;
    } else if (json['images'] is List && (json['images'] as List).isNotEmpty) {
      parsedImage = (json['images'] as List).first.toString();
    }

    // Teknik özellikler
    final Map<String, String> parsedSpecs = {};
    if (json['specs'] is Map) {
      (json['specs'] as Map).forEach((k, v) {
        parsedSpecs[k.toString().toUpperCase()] = v.toString();
      });
    } else {
      if (json['category'] != null) {
        parsedSpecs['CATEGORY'] = json['category'].toString();
      }
      final rating = json['rating'];
      if (rating is Map) {
        parsedSpecs['RATING'] = '${rating['rate']} ★';
        parsedSpecs['REVIEWS'] = '${rating['count']}';
      } else if (rating is num) {
        parsedSpecs['RATING'] = '$rating ★';
      }
      if (json['stock'] != null) {
        parsedSpecs['STOCK'] = '${json['stock']} pcs';
      }
    }

    return Product(
      id: (json['id'] as num).toInt(),
      name: (json['name'] ?? json['title'] ?? '') as String,
      tagline: (json['tagline'] ?? json['brand'] ?? json['category'] ?? '')
          .toString(),
      price: parsedPrice,
      image: parsedImage,
      description: (json['description'] ?? '') as String,
      specs: parsedSpecs,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'tagline': tagline,
      'price': price,
      'image': image,
      'description': description,
      'specs': specs,
    };
  }
}
