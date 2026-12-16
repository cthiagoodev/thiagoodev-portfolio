import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/theme_cubit.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_contact.dart';
import 'package:portfolio_web/features/social_contacts/presentation/widgets/social_links.dart';

class FloatingDock extends StatelessWidget {
  final List<SocialContact> socialContacts;
  final VoidCallback? onHomeTap;
  final Future<void> Function(Uri uri)? onOpenUrl;

  const FloatingDock({
    super.key,
    required this.socialContacts,
    this.onHomeTap,
    this.onOpenUrl,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final themeMode = context.watch<ThemeCubit>().state;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: colorScheme.surface.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: colorScheme.outline),
        boxShadow: [
          BoxShadow(
            color: colorScheme.onSurface.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Tooltip(
            message: 'Início',
            child: Semantics(
              button: true,
              label: 'Início',
              child: IconButton(
                onPressed: onHomeTap,
                icon: const Icon(Icons.home_outlined),
                style: IconButton.styleFrom(
                  backgroundColor: colorScheme.surface,
                  foregroundColor: colorScheme.onSurface,
                  side: BorderSide(color: colorScheme.outline),
                ),
              ),
            ),
          ),
          if (socialContacts.isNotEmpty) ...[
            _DockSeparator(color: colorScheme.outline),
            SocialLinks(contacts: socialContacts, onOpenUrl: onOpenUrl),
          ],
          _DockSeparator(color: colorScheme.outline),
          Tooltip(
            message: 'Tema',
            child: Semantics(
              button: true,
              label: 'Alternar tema',
              child: IconButton(
                onPressed: () => context.read<ThemeCubit>().toggleTheme(),
                icon: Icon(
                  themeMode == ThemeMode.light
                      ? Icons.dark_mode_outlined
                      : Icons.light_mode_outlined,
                ),
                style: IconButton.styleFrom(
                  backgroundColor: colorScheme.surface,
                  foregroundColor: colorScheme.onSurface,
                  side: BorderSide(color: colorScheme.outline),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DockSeparator extends StatelessWidget {
  final Color color;

  const _DockSeparator({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 24,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      color: color,
    );
  }
}
