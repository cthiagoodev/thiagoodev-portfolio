import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';

class AppEyebrowLabel extends StatelessWidget {
  final String label;

  const AppEyebrowLabel(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();

    return Text(
      label,
      style: (tokens?.monoXs ?? theme.textTheme.labelSmall)?.copyWith(
        color: tokens?.accentAmber ?? colorScheme.tertiary,
      ),
    );
  }
}
