import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_contact.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_icon.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_cubit.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_state.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeHeader extends StatelessWidget {
  final Future<void> Function(Uri uri)? onOpenUrl;

  const HomeHeader({super.key, this.onOpenUrl});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();

    return Container(
      padding: const EdgeInsets.only(top: AppSpacing.xl, bottom: AppSpacing.lg),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.6),
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Semantics(
            label: 'Fase da lua',
            child: Icon(
              Icons.dark_mode_outlined,
              size: 16,
              color: tokens?.accentAmber ?? colorScheme.tertiary,
            ),
          ),
          BlocBuilder<SocialContactsCubit, SocialContactsState>(
            builder: (context, state) {
              if (state is! SocialContactsLoaded) {
                return const SizedBox.shrink();
              }

              final emailContact = _findEmailContact(state.contacts);
              if (emailContact == null) {
                return const SizedBox.shrink();
              }

              final displayEmail = emailContact.url.replaceFirst(
                RegExp(r'^mailto:', caseSensitive: false),
                '',
              );
              final linkStyle = (tokens?.monoXs ?? theme.textTheme.labelSmall)
                  ?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    decoration: TextDecoration.underline,
                    decorationColor: colorScheme.outline,
                  );

              return Semantics(
                link: true,
                label: displayEmail,
                child: InkWell(
                  onTap: () => _openEmail(emailContact.url),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xs,
                      vertical: AppSpacing.xs,
                    ),
                    child: Text(displayEmail, style: linkStyle),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  SocialContact? _findEmailContact(List<SocialContact> contacts) {
    for (final contact in contacts) {
      if (contact.icon == SocialIcon.email) {
        return contact;
      }
    }
    return null;
  }

  Future<void> _openEmail(String rawUrl) async {
    final trimmed = rawUrl.trim();
    final uri = trimmed.toLowerCase().startsWith('mailto:')
        ? Uri.tryParse(trimmed)
        : Uri(scheme: 'mailto', path: trimmed);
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
