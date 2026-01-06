import 'package:fpdart/fpdart.dart';
import 'package:sarmad/core/error/exceptions.dart';
import 'package:sarmad/core/error/failures.dart';
import 'package:sarmad/feature/post_screen/data/datascorces/posts_remote_data_source.dart';
import 'package:sarmad/feature/post_screen/domain/entities/posts_entities.dart';
import 'package:sarmad/feature/post_screen/domain/repositories/posts_repositories.dart';

class PostsRepositoriesImp implements PostsRepositories {
  final PostsRemoteDataSource remoteDataSource;
  PostsRepositoriesImp({required this.remoteDataSource});
  @override
  Future<Either<Failures, List<PostsEntities>>> getUserPosts() async {
    try {
      final posts = await remoteDataSource.getUserPosts();
      return right(posts);
    } on ServerException catch (e) {
      return left(Failures(message: e.message));
    } catch (e) {
      return left(Failures(message: "An unexpected error occurred: $e"));
    }
  }
  
  @override
  Future<Either<Failures, List<PostsEntities>>> getUserPostsById(int id) async {
    try{
      final posts = await remoteDataSource.getUserPostsById(id);
      return right(posts);
    } on ServerException catch (e) {
      return left(Failures(message: e.message));
    } catch (e) {
      return left(Failures(message: "An unexpected error occurred: $e"));
    }
  }
}
