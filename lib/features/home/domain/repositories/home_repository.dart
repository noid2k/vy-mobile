import 'package:vy_mobile/core/errors/failures.dart';
import 'package:vy_mobile/features/home/domain/entities/home_page_data.dart';

abstract class HomeRepository {
  Future<({HomePageData? homePage, Failure? failure})> getHomePage();
}
