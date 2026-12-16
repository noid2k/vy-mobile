import 'package:vy_mobile/core/errors/failures.dart';
import 'package:vy_mobile/features/home/domain/entities/home_page_data.dart';
import 'package:vy_mobile/features/home/domain/repositories/home_repository.dart';

class GetHomePageUseCase {
  final HomeRepository _repository;

  GetHomePageUseCase(this._repository);

  Future<({HomePageData? homePage, Failure? failure})> call() =>
      _repository.getHomePage();
}
