import 'package:flutter/material.dart';
import 'package:frontend/Core/utils/app_dimensions.dart';
import 'package:frontend/features/cart/domain/entities/card_item_entity.dart';
import 'package:frontend/features/cart/presentation/widgets/app_surface_card.dart';
import 'package:frontend/features/widgets/app_network_image.dart';

class CartItemCard extends StatelessWidget {
  const CartItemCard({
    super.key,
    required this.model,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  final CartItemEntity model;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final compact = MediaQuery.sizeOf(context).width < 500;

    return AppSurfaceCard(
      child: Row(
        children: [
          SizedBox(
            width: compact ? 56 : 88,
            height: compact ? 56 : 88,
            child: AppNetworkImage(
              imageUrl: model.imageUrl,
              borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
            ),
          ),
          const SizedBox(width: AppDimensions.spacingLg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SelectableText(
                  model.title,
                  style: compact
                      ? textTheme.titleMedium
                      : textTheme.headlineMedium,
                ),
                const SizedBox(height: AppDimensions.spacingXs),
                SelectableText(model.subtitle, style: textTheme.bodyMedium),
                const SizedBox(height: AppDimensions.spacingMd),
                SelectableText(
                  '\$${(model.unitPrice * model.quantity).toStringAsFixed(2)}',
                  style: textTheme.headlineMedium?.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppDimensions.spacingMd),
          Column(
            children: [
              IconButton(
                tooltip: "Remove item",
                onPressed: onRemove,
                icon: const Icon(Icons.delete_outline),
              ),
              Container(
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingMd,
                  vertical: AppDimensions.paddingSm,
                ),
                child: Row(
                  children: [
                    InkWell(
                      onTap: onDecrement,
                      child: Icon(
                        Icons.remove,
                        size: AppDimensions.iconSm,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(width: AppDimensions.spacingMd),
                    SelectableText(
                      '${model.quantity}',
                      style: textTheme.labelLarge,
                    ),
                    const SizedBox(width: AppDimensions.spacingMd),
                    InkWell(
                      onTap: onIncrement,
                      child: Icon(
                        Icons.add,
                        size: AppDimensions.iconSm,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
