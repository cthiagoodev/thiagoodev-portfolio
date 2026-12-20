import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/app.dart';
import 'package:portfolio_web/core/di/injection.dart';

void main() {
  setupDependencies();
  runApp(const PortfolioApp());
}
