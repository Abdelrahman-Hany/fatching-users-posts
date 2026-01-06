part of 'posts_bloc.dart';

@immutable
sealed class PostsEvent {}
final class GetPostsEvent extends PostsEvent {}
final class GetPostsByIdEvent extends PostsEvent {
  final int id;
  GetPostsByIdEvent(this.id);
}