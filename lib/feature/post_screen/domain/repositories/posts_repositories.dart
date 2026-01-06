import 'package:fpdart/fpdart.dart';
import 'package:sarmad/core/error/failures.dart';
import 'package:sarmad/feature/post_screen/domain/entities/posts_entities.dart';

abstract interface class PostsRepositories {
  Future<Either<Failures, List<PostsEntities>>> getUserPosts();
  Future<Either<Failures, List<PostsEntities>>> getUserPostsById(int id);
}