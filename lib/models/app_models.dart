class Product {
  final String imageUrl;
  final String title;
  final String price;
  final String? originalPrice;
  final double rating;
  final int reviewCount;
  final bool isSale;

  Product({
    required this.imageUrl,
    required this.title,
    required this.price,
    this.originalPrice,
    required this.rating,
    required this.reviewCount,
    this.isSale = false,
  });
}

class NewsArticle {
  final String imageUrl;
  final String title;
  final String subtitle;
  final String date;

  NewsArticle({
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.date,
  });
}

class Category {
  final String label;
  final int icon;

  Category({required this.label, required this.icon});
}
