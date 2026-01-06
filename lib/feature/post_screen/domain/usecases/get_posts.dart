import 'package:fpdart/fpdart.dart';
import 'package:sarmad/core/error/failures.dart';
import 'package:sarmad/core/usecases/usecases.dart';
import 'package:sarmad/feature/post_screen/domain/entities/posts_entities.dart';
import 'package:sarmad/feature/post_screen/domain/repositories/posts_repositories.dart';

class GetUsersPosts implements Usecase<List<PostsEntities>, NoParams> {
  final PostsRepositories repository;

  GetUsersPosts({required this.repository});

  @override
  Future<Either<Failures, List<PostsEntities>>> call(NoParams params) async {
    return await repository.getUserPosts();
  }
}