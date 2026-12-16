import 'package:vy_mobile/core/errors/exceptions.dart';
import 'package:vy_mobile/core/errors/failures.dart';
import 'package:vy_mobile/core/utils/logger.dart';
import 'package:vy_mobile/features/home/data/datasources/home_remote_datasource.dart';
import 'package:vy_mobile/features/home/domain/entities/home_page_data.dart';
import 'package:vy_mobile/features/home/domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDatasource _remoteDatasource;

  HomeRepositoryImpl({required this._remoteDatasource});

  @override
  Future<({HomePageData? homePage, Failure? failure})> getHomePage() async {
    try {
      final model = await _remoteDatasource.getHomePage();
      return (homePage: model.toEntity(), failure: null);
    } on ServerException catch (e) {
      return (homePage: null, failure: ServerFailure(message: e.message));
    } catch (e) {
      Log.e('Get home page error', e);
      return (
        homePage: null,
        failure: const ServerFailure(message: 'Failed to load home page')
      );
    }
  }
}
