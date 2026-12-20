import 'package:portfolio_web/features/about/data/datasources/about_remote_datasource.dart';
import 'package:portfolio_web/features/about/domain/entities/about.dart';
import 'package:portfolio_web/features/about/domain/entities/about_interest.dart';
import 'package:portfolio_web/features/about/domain/repositories/about_repository.dart';

class AboutRepositoryImpl implements AboutRepository {
  static const List<AboutInterest> _defaultInterests = [
    AboutInterest(
      title: 'Universo',
      description: 'Acompanhando astronomia, espaço e como as coisas funcionam em grande escala.',
      icon: AboutInterestIcon.universe,
    ),
    AboutInterest(
      title: 'Som & Rotina',
      description: 'Violão, vida saudável e playlists lo-fi no fim do dia.',
      icon: AboutInterestIcon.music,
    ),
    AboutInterest(
      title: 'Escrita & Notas',
      description: 'Documentando aprendizados e reflexões sem pressa.',
      icon: AboutInterestIcon.writing,
    ),
  ];

  final AboutRemoteDatasource _remoteDatasource;

  const AboutRepositoryImpl(this._remoteDatasource);

  @override
  Future<About?> getAbout() async {
    final model = await _remoteDatasource.getAbout();
    return model?.toEntity(interests: _defaultInterests);
  }
}
