import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vy_mobile/core/errors/exceptions.dart';
import 'package:vy_mobile/features/blog/data/datasources/blog_remote_datasource.dart';
import 'package:vy_mobile/features/blog/domain/entities/article.dart';

// State
abstract class BlogState extends Equatable {
  const BlogState();
  @override
  List<Object?> get props => [];
}

class BlogInitial extends BlogState {
  const BlogInitial();
}

class BlogLoading extends BlogState {
  const BlogLoading();
}

class BlogLoaded extends BlogState {
  final List<Article> articles;
  const BlogLoaded({required this.articles});
  @override
  List<Object?> get props => [articles];
}

class BlogError extends BlogState {
  final String message;
  const BlogError({required this.message});
  @override
  List<Object?> get props => [message];
}

// Cubit
class BlogCubit extends Cubit<BlogState> {
  final BlogRemoteDatasource _datasource;

  BlogCubit({required this._datasource})
      : super(const BlogInitial());

  Future<void> loadArticles() async {
    emit(const BlogLoading());
    try {
      final articles = await _datasource.getArticles();
      emit(BlogLoaded(articles: articles));
    } on ServerException catch (e) {
      emit(BlogError(message: e.message));
    } catch (e) {
      emit(const BlogError(message: 'Failed to load articles'));
    }
  }
}
