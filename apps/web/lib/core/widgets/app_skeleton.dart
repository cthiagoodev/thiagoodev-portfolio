import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AppSkeleton extends StatelessWidget {
  final bool enabled;
  final bool ignoreContainers;
  final bool enableSwitchAnimation;
  final Widget child;

  const AppSkeleton({
    super.key,
    required this.enabled,
    required this.child,
    this.ignoreContainers = true,
    this.enableSwitchAnimation = true,
  });

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: enabled,
      ignoreContainers: ignoreContainers,
      enableSwitchAnimation: enableSwitchAnimation,
      child: child,
    );
  }
}
