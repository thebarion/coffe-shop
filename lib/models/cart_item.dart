import 'product.dart';

class SelectedOption {
  final String optionName;
  final OptionChoice choice;

  SelectedOption({required this.optionName, required this.choice});
}

class CartItem {
  final String id;
  final Product product;
  final List<SelectedOption> selectedOptions;
  int quantity;

  CartItem({
    required this.id,
    required this.product,
    required this.selectedOptions,
    this.quantity = 1,
  });

  double get totalPrice {
    double total = product.basePrice;
    for (var opt in selectedOptions) {
      total += opt.choice.priceDelta;
    }
    return total * quantity;
  }
}
