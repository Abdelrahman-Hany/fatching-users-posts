part of 'posts_bloc.dart';

@immutable
sealed class PostsState {}

final class PostsInitial extends PostsState {}

final class PostsLoading extends PostsState {}

final class PostsSuccess extends PostsState {
  final List<PostsEntities> posts;
  PostsSuccess(this.posts);
}

final class PostsFailure extends PostsState {
  final String message;
  PostsFailure(this.message);
}
