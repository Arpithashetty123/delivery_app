
import 'package:cached_network_image/cached_network_image.dart';
import 'package:delivery/core/models/subscription_item_data.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class FlexiboxProductsDialouge extends HookConsumerWidget {
  const FlexiboxProductsDialouge({
    super.key, 
    required this.flexiboxProductsData,
  });

  final List<FlexiboxData>? flexiboxProductsData;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = context.scheme;
    final style = context.style;

    return Dialog(
      child: SingleChildScrollView(
        child: LayoutBuilder(
          builder: (context, ctx) => SizedBox(
            width: 500,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Box Product',
                          style: style.titleMedium,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close_rounded),
                      )
                    ],
                  ),
                  const Divider(),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (flexiboxProductsData == null || flexiboxProductsData!.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16.0),
                            child: Text(
                              'No products in this box',
                              style: style.bodyMedium?.copyWith(
                                color: scheme.outline,
                              ),
                            ),
                          )
                        else
                          ...flexiboxProductsData!.map((productData) {
                            final productName = productData.productName;
                            final variationName = productData.variation?.name;
                            final image = productData.image.isNotEmpty == true 
                                ? productData.image.first 
                                : productData.variation?.image?.firstOrNull;
                            final qty = productData.productQuantity;
        
                            return ListTile(
                              contentPadding: const EdgeInsets.all(0),
                              leading: image != null
                                  ? CachedNetworkImage(
                                      imageUrl: image,
                                      width: 50,
                                      height: 50,
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) => 
                                          CircularProgressIndicator(),
                                      errorWidget: (context, url, error) => 
                                          Icon(Icons.image_not_supported),
                                  )
                                  : const Icon(Icons.image_not_supported),
                              title: Text(
                                productName ?? 'Unknown Product',
                                style: style.titleMedium,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (variationName != null)
                                    Text(
                                      variationName,
                                      style: style.labelSmall?.copyWith(
                                        color: scheme.outline,
                                      ),
                                    ),
                                ],
                              ),
                              trailing: Text(
                                'Qty: $qty',
                                style: style.titleSmall?.copyWith(
                                  fontSize: 14,
                                  color: scheme.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            );
                          }).toList(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}