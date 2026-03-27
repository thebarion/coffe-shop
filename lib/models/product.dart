enum OptionType { single, multiple }

class ProductOption {
  final String name;
  final List<OptionChoice> choices;
  final OptionType type;

  ProductOption({required this.name, required this.choices, required this.type});
}

class OptionChoice {
  final String name;
  final double priceDelta;

  OptionChoice({required this.name, this.priceDelta = 0.0});
}

class Product {
  final String id;
  final String name;
  final String description;
  final double basePrice;
  final String categoryId;
  final String imageUrl;
  final String? localImage; // Local asset path (preferred over imageUrl)
  final List<ProductOption> options;
  final List<String> tags; // e.g. 'Fairtrade', 'New'
  final String kcal;
  final String? brand;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.basePrice,
    required this.categoryId,
    required this.imageUrl,
    this.localImage,
    this.options = const [],
    this.tags = const [],
    required this.kcal,
    this.brand,
  });
}
