import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';

class AppPageShell extends StatelessWidget {
  final Widget child;
  final Widget? header;
  final Widget? breadcrumb;
  final Widget? footer;
  final double maxWidth;

  const AppPageShell({
    super.key,
    required this.child,
    this.header,
    this.breadcrumb,
    this.footer,
    this.maxWidth = 800,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final horizontalPadding = constraints.maxWidth < 600
              ? 20.0
              : AppSpacing.lg;

          return SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    0,
                    horizontalPadding,
                    AppSpacing.xxl,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ?header,
                      if (breadcrumb != null) ...[
                        const SizedBox(height: AppSpacing.xl),
                        breadcrumb!,
                      ],
                      const SizedBox(height: AppSpacing.lg),
                      child,
                      if (footer != null) ...[
                        const SizedBox(height: AppSpacing.section),
                        footer!,
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
