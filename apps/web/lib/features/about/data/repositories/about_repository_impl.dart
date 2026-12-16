import 'package:portfolio_web/features/about/data/datasources/about_remote_datasource.dart';
import 'package:portfolio_web/features/about/domain/entities/about.dart';
import 'package:portfolio_web/features/about/domain/repositories/about_repository.dart';

class AboutRepositoryImpl implements AboutRepository {
  final AboutRemoteDatasource _remoteDatasource;

  const AboutRepositoryImpl(this._remoteDatasource);

  @override
  Future<About?> getAbout() async {
    final model = await _remoteDatasource.getAbout();
    return model?.toEntity();
  }
}
