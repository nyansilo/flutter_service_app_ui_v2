import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart'; // Import containing your BuildContextX extension
import '../../../../service_catalog/presentation/screens/service_catalog_screen.dart';

class CategoryItem {
  final String label;
  final IconData icon;
  final Color? customColor;

  const CategoryItem({
    required this.label,
    required this.icon,
    this.customColor,
  });
}

class HomeCategoryDiscoveryGrid extends StatelessWidget {
  const HomeCategoryDiscoveryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final List<CategoryItem> categories = [
      const CategoryItem(
        label: 'Cleaning',
        icon: Icons.cleaning_services_rounded,
      ),
      const CategoryItem(
        label: 'Electrical',
        icon: Icons.electric_bolt_rounded,
      ),
      const CategoryItem(label: 'Plumbing', icon: Icons.plumbing_rounded),
      const CategoryItem(label: 'Painting', icon: Icons.format_paint_rounded),
      const CategoryItem(label: 'Appliance', icon: Icons.router_rounded),
      const CategoryItem(label: 'Pest Control', icon: Icons.bug_report_rounded),
      const CategoryItem(label: 'Carpentry', icon: Icons.gavel_rounded),
      const CategoryItem(label: 'More', icon: Icons.grid_view_rounded),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: categories.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: AppDimensions.paddingXS,
        mainAxisSpacing: AppDimensions.paddingS,
        childAspectRatio: 0.85,
      ),
      itemBuilder: (context, index) {
        final category = categories[index];
        return InkWell(
          borderRadius: BorderRadius.circular(AppDimensions.radiusL),
          onTap: () {
            final targetCategory = category.label == 'More'
                ? 'All Services'
                : category.label;

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ServiceCatalogDashboardScreen(
                  initialCategory: targetCategory,
                ),
              ),
            );
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(AppDimensions.paddingM),
                decoration: BoxDecoration(
                  // Clean context extension theme bindings
                  color: context.colorScheme.primaryContainer.withValues(
                    alpha: 0.25,
                  ),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                  border: Border.all(
                    color: context.colorScheme.primaryContainer.withValues(
                      alpha: 0.4,
                    ),
                  ),
                ),
                child: Icon(
                  category.icon,
                  color: context.colorScheme.primary,
                  size: AppDimensions.iconM,
                ),
              ),
              // RERECTIFIED: Swapped out hardcoded vertical sizing for design spacing layout tokens
              AppDimensions.gapM,
              Text(
                category.label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: context.colorScheme.onSurface,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
