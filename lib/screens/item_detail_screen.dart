import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../models/cart_item.dart';
import '../providers/cart_provider.dart';
import '../theme/app_colors.dart';
import '../utils/animated_cart_overlay.dart';
import '../utils/global_keys.dart';

class ItemDetailScreen extends StatefulWidget {
  const ItemDetailScreen({super.key});

  @override
  State<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends State<ItemDetailScreen> {
  Product? _product;
  final Map<String, List<OptionChoice>> _selectedOptions = {};
  
  // Future GlobalKey for the 'Add to Cart' button particle animation
  final GlobalKey _addButtonKey = GlobalKey();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_product == null) {
      _product = ModalRoute.of(context)!.settings.arguments as Product?;
      if (_product != null) {
        for (var opt in _product!.options) {
          if (opt.type == OptionType.single && opt.choices.isNotEmpty) {
            _selectedOptions[opt.name] = [opt.choices.first];
          } else {
            _selectedOptions[opt.name] = [];
          }
        }
      }
    }
  }

  double get _currentPrice {
    if (_product == null) return 0.0;
    double total = _product!.basePrice;
    for (var choices in _selectedOptions.values) {
      for (var choice in choices) {
        total += choice.priceDelta;
      }
    }
    return total;
  }

  void _addToCart() {
    if (_product == null) return;
    
    final selections = <SelectedOption>[];
    _selectedOptions.forEach((optName, choices) {
      for (var choice in choices) {
        selections.add(SelectedOption(optionName: optName, choice: choice));
      }
    });

    final cartItem = CartItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      product: _product!,
      selectedOptions: selections,
      quantity: 1,
    );

    Provider.of<CartProvider>(context, listen: false).addItem(cartItem);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${_product!.name} added to order!', 
          style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600)),
        backgroundColor: AppColors.sageGreen,
        duration: const Duration(seconds: 2),
      ),
    );

    AnimatedCartOverlay.flyToCart(
      context: context,
      startKey: _addButtonKey,
      endKey: GlobalKeys.orderTabKey,
      flyingWidget: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          image: DecorationImage(
            image: _product!.localImage != null
                ? AssetImage(_product!.localImage!) as ImageProvider
                : NetworkImage(_product!.imageUrl),
            fit: BoxFit.cover,
          ),
          border: Border.all(color: AppColors.accent, width: 2),
        ),
      ),
      onComplete: () {
        // Animation completed
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_product == null) {
      return const Scaffold(
        backgroundColor: AppColors.surface,
        body: Center(child: Text('Product not found')),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // Hero Image
              SliverToBoxAdapter(
                child: Stack(
                  clipBehavior: Clip.antiAlias,
                  children: [
                    ClipRRect(
                      clipBehavior: Clip.antiAlias,
                      child: SizedBox(
                        height: MediaQuery.of(context).size.height * 0.45,
                        width: double.infinity,
                        child: _product!.localImage != null
                            ? Image.asset(
                                _product!.localImage!,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  color: AppColors.primaryContainer,
                                ),
                              )
                            : Image.network(
                                _product!.imageUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  color: AppColors.primaryContainer,
                                ),
                              ),
                      ),
                    ),
                    // Top App Bar Controls
                    Positioned(
                      top: MediaQuery.of(context).padding.top + 8,
                      left: 24,
                      right: 24,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _CircleButton(
                            icon: Icons.arrow_back,
                            onTap: () => Navigator.pop(context),
                          ),
                          _CircleButton(
                            icon: Icons.share,
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Content Sheet
              SliverToBoxAdapter(
                child: Container(
                  transform: Matrix4.translationValues(0, -24, 0),
                  decoration: const BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                  ),
                  padding: const EdgeInsets.fromLTRB(32, 40, 32, 120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16), // Ensure proper spacing between image and text
                      // Badge / Tags
                      if (_product!.tags.isNotEmpty)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _product!.categoryId.toUpperCase(),
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.8,
                                color: AppColors.warmBrown,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.sageGreen.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    _product!.tags.first.toUpperCase(),
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.8,
                                      color: AppColors.sageGreen,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  const Icon(Icons.check,
                                      size: 12, color: AppColors.sageGreen),
                                ],
                              ),
                            ),
                          ],
                        ),
                      const SizedBox(height: 8),
                      // Item Name
                      Text(
                        _product!.name,
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          fontStyle: FontStyle.italic,
                          color: AppColors.darkText,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Description
                      Text(
                        _product!.description,
                        style: GoogleFonts.nunitoSans(
                          fontSize: 13,
                          color: AppColors.warmBrown,
                          height: 1.7,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Calories & Brand
                      Row(
                        children: [
                          const Icon(Icons.local_fire_department,
                              size: 16, color: AppColors.lightBrown),
                          const SizedBox(width: 6),
                          Text(
                            _product!.kcal,
                            style: GoogleFonts.nunitoSans(
                              fontSize: 12,
                              color: AppColors.lightBrown,
                            ),
                          ),
                          if (_product!.brand != null) ...[
                            const SizedBox(width: 16),
                            Text(
                              _product!.brand!,
                              style: GoogleFonts.cormorantGaramond(
                                fontSize: 13,
                                fontStyle: FontStyle.italic,
                                color: const Color(0xFF693B1F),
                              ),
                            ),
                          ],
                        ],
                      ),
                      
                      // Dynamic Options
                      if (_product!.options.isNotEmpty) ...[
                        const SizedBox(height: 32),
                        for (var option in _product!.options) ...[
                          Text(
                            option.name.toUpperCase(),
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.8,
                              color: AppColors.warmBrown,
                            ),
                          ),
                          const SizedBox(height: 12),
                          if (option.type == OptionType.single)
                            _buildSingleChoiceWrap(option)
                          else
                            _buildMultipleChoiceList(option),
                          const SizedBox(height: 24),
                        ],
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
          // Sticky Footer
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Container(
                padding: const EdgeInsets.fromLTRB(32, 16, 32, 16),
                decoration: BoxDecoration(
                  color: AppColors.surface.withValues(alpha: 0.95),
                  border: Border(
                    top: BorderSide(
                      color: AppColors.outlineVariant.withValues(alpha: 0.1),
                    ),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                  Text(
                    '\$${_currentPrice.toStringAsFixed(2)}',
                    style: GoogleFonts.cormorantGaramond(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: AppColors.darkText,
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: SizedBox(
                      height: 52,
                      child: ElevatedButton(
                        key: _addButtonKey,
                        onPressed: _addToCart,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.accent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 8,
                          shadowColor: AppColors.accent.withValues(alpha: 0.2),
                        ),
                        child: Text(
                          'Add to Order',
                          style: GoogleFonts.nunitoSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

  Widget _buildSingleChoiceWrap(ProductOption option) {
    final currentSelection = _selectedOptions[option.name]?.firstOrNull;

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: option.choices.map((choice) {
        final isSelected = currentSelection == choice;
        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedOptions[option.name] = [choice];
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.accent : AppColors.warmBeige,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              _formatChoiceName(choice),
              style: GoogleFonts.nunitoSans(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: isSelected ? Colors.white : AppColors.darkText,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMultipleChoiceList(ProductOption option) {
    final selections = _selectedOptions[option.name] ?? [];

    return Column(
      children: option.choices.map((choice) {
        final isSelected = selections.contains(choice);
        return GestureDetector(
          onTap: () {
            setState(() {
              if (isSelected) {
                selections.remove(choice);
              } else {
                selections.add(choice);
              }
            });
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.sageGreen.withValues(alpha: 0.1) : AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? AppColors.sageGreen : AppColors.outlineVariant.withValues(alpha: 0.2),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _formatChoiceName(choice),
                  style: GoogleFonts.nunitoSans(
                    fontSize: 14,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected ? AppColors.sageGreen : AppColors.onSurfaceVariant,
                  ),
                ),
                if (isSelected)
                  const Icon(Icons.check_circle, color: AppColors.sageGreen, size: 20)
                else
                  const Icon(Icons.circle_outlined, color: AppColors.outlineVariant, size: 20),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  String _formatChoiceName(OptionChoice choice) {
    if (choice.priceDelta == 0) return choice.name;
    final sign = choice.priceDelta > 0 ? '+' : '';
    return '${choice.name} ($sign\$${choice.priceDelta.toStringAsFixed(2)})';
  }
}

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(
            color: AppColors.outlineVariant.withValues(alpha: 0.3),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
            ),
          ],
        ),
        child: Icon(icon, size: 20, color: AppColors.primary),
      ),
    );
  }
}
