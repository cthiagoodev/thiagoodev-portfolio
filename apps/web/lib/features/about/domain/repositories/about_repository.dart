import 'package:portfolio_web/features/about/domain/entities/about.dart';

abstract interface class AboutRepository {
  Future<About?> getAbout();
}
