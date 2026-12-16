import 'package:get_it/get_it.dart';
import 'package:vy_mobile/core/network/api_client.dart';
import 'package:vy_mobile/core/routing/app_router.dart';
import 'package:vy_mobile/core/storage/token_storage.dart';
import 'package:vy_mobile/features/blog/data/datasources/blog_remote_datasource.dart';
import 'package:vy_mobile/features/blog/presentation/bloc/blog_cubit.dart';
import 'package:vy_mobile/features/designers/data/datasources/designers_remote_datasource.dart';
import 'package:vy_mobile/features/designers/presentation/bloc/designers_cubit.dart';
import 'package:vy_mobile/features/home/data/datasources/home_remote_datasource.dart';
import 'package:vy_mobile/features/home/data/repositories/home_repository_impl.dart';
import 'package:vy_mobile/features/home/domain/repositories/home_repository.dart';
import 'package:vy_mobile/features/home/domain/usecases/get_home_page_usecase.dart';
import 'package:vy_mobile/features/home/presentation/bloc/home_cubit.dart';
import 'package:vy_mobile/features/selections/data/datasources/selections_remote_datasource.dart';
import 'package:vy_mobile/features/selections/presentation/bloc/selections_cubit.dart';
import 'package:vy_mobile/features/store/data/datasources/store_remote_datasource.dart';
import 'package:vy_mobile/features/store/presentation/bloc/store_cubit.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // ---- Core ----
  getIt.registerLazySingleton<TokenStorage>(() => TokenStorage());

  getIt.registerLazySingleton<ApiClient>(
    () => ApiClient(tokenStorage: getIt<TokenStorage>()),
  );

  // ---- Home feature ----
  getIt.registerLazySingleton<HomeRemoteDatasource>(
    () => HomeRemoteDatasource(apiClient: getIt<ApiClient>()),
  );

  getIt.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(
      remoteDatasource: getIt<HomeRemoteDatasource>(),
    ),
  );

  getIt.registerLazySingleton(
      () => GetHomePageUseCase(getIt<HomeRepository>()));

  getIt.registerFactory<HomeCubit>(
    () => HomeCubit(getHomePageUseCase: getIt<GetHomePageUseCase>()),
  );

  // ---- Store feature ----
  getIt.registerLazySingleton<StoreRemoteDatasource>(
    () => StoreRemoteDatasource(apiClient: getIt<ApiClient>()),
  );

  getIt.registerFactory<StoreCubit>(
    () => StoreCubit(datasource: getIt<StoreRemoteDatasource>()),
  );

  // ---- Designers feature ----
  getIt.registerLazySingleton<DesignersRemoteDatasource>(
    () => DesignersRemoteDatasource(apiClient: getIt<ApiClient>()),
  );

  getIt.registerFactory<DesignersCubit>(
    () => DesignersCubit(datasource: getIt<DesignersRemoteDatasource>()),
  );

  // ---- Selections feature ----
  getIt.registerLazySingleton<SelectionsRemoteDatasource>(
    () => SelectionsRemoteDatasource(apiClient: getIt<ApiClient>()),
  );

  getIt.registerFactory<SelectionsCubit>(
    () => SelectionsCubit(datasource: getIt<SelectionsRemoteDatasource>()),
  );

  // ---- Blog feature ----
  getIt.registerLazySingleton<BlogRemoteDatasource>(
    () => BlogRemoteDatasource(apiClient: getIt<ApiClient>()),
  );

  getIt.registerFactory<BlogCubit>(
    () => BlogCubit(datasource: getIt<BlogRemoteDatasource>()),
  );

  // ---- Routing ----
  getIt.registerLazySingleton<AppRouter>(() => AppRouter());
}
