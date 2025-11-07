class Menu {
  final int menuId;
  final String name;
  final int price;
  final Category? category;
  final String? imageUrl;

  Menu({
    required this.menuId,
    required this.name,
    required this.price,
    this.category,
    this.imageUrl,
  });

  factory Menu.fromJson(Map<String, dynamic> json) {
    return Menu(
      menuId: json['menu_id'],
      name: json['name'],
      price: json['price'],
      category:
          json['category'] != null ? Category.fromJson(json['category']) : null,
      imageUrl: json['image_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'menu_id': menuId,
      'name': name,
      'price': price,
      'category': category?.toJson(),
      'image_url': imageUrl,
    };
  }
}

class Category {
  final int categoryId;
  final String name;

  Category({
    required this.categoryId,
    required this.name,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      categoryId: json['category_id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'category_id': categoryId,
      'name': name,
    };
  }
}
