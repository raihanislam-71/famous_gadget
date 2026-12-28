import 'package:famous_gadget/models/product.dart';
import 'package:famous_gadget/models/product_catalog.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'app_navigation.dart';

class HeaderSearchBox extends StatelessWidget {
  const HeaderSearchBox({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return RawAutocomplete<Product>(
      textEditingController: controller,
      displayStringForOption: (product) => product.name,
      optionsBuilder: (value) {
        final query = value.text.trim().toLowerCase();
        if (query.isEmpty) return const Iterable<Product>.empty();
        return ProductCatalog.searchableProducts
            .where((product) => product.name.toLowerCase().contains(query))
            .take(6);
      },
      onSelected: _openProduct,
      fieldViewBuilder: (context, fieldController, focusNode, _) {
        return SizedBox(
          height: 44,
          child: TextField(
            controller: fieldController,
            focusNode: focusNode,
            textInputAction: TextInputAction.search,
            onSubmitted: _openProductSearch,
            decoration: InputDecoration(
              hintText: 'Search authentic smart watches, earbuds, gimbals...',
              prefixIcon: const Icon(Icons.search, size: 20),
              suffixIcon: Padding(
                padding: const EdgeInsets.all(4),
                child: FilledButton(
                  onPressed: () => _openProductSearch(fieldController.text),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    minimumSize: Size.zero,
                  ),
                  child: const Text('Search'),
                ),
              ),
              filled: true,
              fillColor: Theme.of(context).scaffoldBackgroundColor,
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
              border: _border(context),
              enabledBorder: _border(context),
            ),
          ),
        );
      },
      optionsViewBuilder: _buildOptions,
    );
  }

  Widget _buildOptions(
    BuildContext context,
    AutocompleteOnSelected<Product> onSelected,
    Iterable<Product> options,
  ) {
    final products = options.toList(growable: false);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final menuWidth = screenWidth < 460 ? screenWidth - 32 : 460.0;

    return Align(
      alignment: Alignment.topLeft,
      child: Material(
        color: Theme.of(context).colorScheme.surface,
        elevation: 8,
        clipBehavior: Clip.antiAlias,
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          width: menuWidth,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 6),
            shrinkWrap: true,
            itemCount: products.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final product = products[index];
              return ListTile(
                leading: _ProductThumbnail(product: product),
                title: Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  '৳${NumberFormat('#,##0').format(product.price)}',
                ),
                trailing: product.isInStock
                    ? null
                    : const Text(
                        'Out of stock',
                        style: TextStyle(fontSize: 11),
                      ),
                onTap: () => onSelected(product),
              );
            },
          ),
        ),
      ),
    );
  }

  OutlineInputBorder _border(BuildContext context) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: BorderSide(color: Theme.of(context).dividerColor),
  );

  void _openProductSearch(String query) {
    AppRoutes.toNamed<void>(
      route: AppRoutes.search,
      arguments: {'searchQuery': query.trim()},
    );
  }

  void _openProduct(Product product) {
    AppRoutes.toNamed<void>(
      route: product.isInStock
          ? AppRoutes.productDetails
          : AppRoutes.outOfStockProduct,
      arguments: {'productId': product.id},
    );
  }
}

class _ProductThumbnail extends StatelessWidget {
  const _ProductThumbnail({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(
        product.imagePath,
        width: 44,
        height: 44,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => const SizedBox(
          width: 44,
          height: 44,
          child: Icon(Icons.devices_other),
        ),
      ),
    );
  }
}
