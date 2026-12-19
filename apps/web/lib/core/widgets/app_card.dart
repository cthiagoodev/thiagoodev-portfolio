import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final Color? borderColor;
  final VoidCallback? onTap;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.color,
    this.borderColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final borderRadius = BorderRadius.circular(AppRadius.md);
    final resolvedColor = color ?? colorScheme.surfaceContainer;
    final resolvedBorderColor = borderColor ?? colorScheme.outlineVariant;

    if (onTap == null) {
      return Container(
        padding: padding,
        decoration: BoxDecoration(
          color: resolvedColor,
          borderRadius: borderRadius,
          border: Border.all(color: resolvedBorderColor),
        ),
        child: child,
      );
    }

    return Material(
      color: resolvedColor,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius,
        side: BorderSide(color: resolvedBorderColor),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: borderRadius,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
