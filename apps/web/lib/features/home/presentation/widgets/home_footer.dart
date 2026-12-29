import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_widgets.dart';
import 'package:portfolio_web/features/social_contacts/social_contacts.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeFooter extends StatelessWidget {
  static const String _playlistUrl =
      'https://www.youtube.com/watch?v=jfKfPfyJRdk';

  final Future<void> Function(Uri uri)? onOpenUrl;

  const HomeFooter({super.key, this.onOpenUrl});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();

    return Container(
      padding: const EdgeInsets.only(top: AppSpacing.lg),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colorScheme.outlineVariant)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isCompact = constraints.maxWidth < 640;
          final signature = Text(
            '© ${DateTime.now().year} Thiago Sousa',
            style: (tokens?.monoXs ?? theme.textTheme.labelSmall)?.copyWith(
              color: tokens?.onSurfaceMuted ?? colorScheme.onSurfaceVariant,
            ),
          );
          final links = BlocBuilder<SocialContactsCubit, SocialContactsState>(
            builder: (context, state) {
              final isLoading =
                  state is SocialContactsInitial ||
                  state is SocialContactsLoading;
              final contacts = isLoading
                  ? List.generate(
                      3,
                      (index) => SocialContact(
                        uuid: 'skeleton-social-$index',
                        name: BoneMock.words(1),
                        url: 'https://example.com',
                        icon: SocialIcon.github,
                      ),
                    )
                  : state is SocialContactsLoaded
                  ? state.contacts
                        .where((c) => c.icon != SocialIcon.email)
                        .toList()
                  : const <SocialContact>[];

              return AppSkeleton(
                enabled: isLoading,
                child: Wrap(
                  spacing: AppSpacing.lg,
                  runSpacing: AppSpacing.sm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    for (final contact in contacts)
                      AppLink(
                        label: contact.name,
                        onTap: isLoading
                            ? null
                            : () => _handleOpenUrl(contact.url),
                      ),
                    AppLink(
                      label: 'late evenings',
                      leadingIcon: Icons.headphones,
                      semanticLabel: 'Playlist lo-fi (late evenings)',
                      onTap: () => _handleOpenUrl(_playlistUrl),
                    ),
                  ],
                ),
              );
            },
          );

          if (isCompact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                signature,
                const SizedBox(height: AppSpacing.md),
                links,
              ],
            );
          }

          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              signature,
              const SizedBox(width: AppSpacing.md),
              Flexible(child: links),
            ],
          );
        },
      ),
    );
  }

  Future<void> _handleOpenUrl(String rawUrl) async {
    final uri = Uri.tryParse(rawUrl);
    if (uri == null) {
      return;
    }

    final opener = onOpenUrl ?? _launchExternalUrl;
    await opener(uri);
  }

  static Future<void> _launchExternalUrl(Uri uri) async {
    await launchUrl(uri, mode: LaunchMode.platformDefault);
  }
}
