import 'package:equatable/equatable.dart';
import 'package:vy_mobile/features/home/domain/entities/home_page_data.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final HomePageData homePage;
  const HomeLoaded({required this.homePage});

  @override
  List<Object?> get props => [homePage];
}

class HomeError extends HomeState {
  final String message;
  const HomeError({required this.message});

  @override
  List<Object?> get props => [message];
}
