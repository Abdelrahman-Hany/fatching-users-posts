import 'package:fpdart/fpdart.dart';
import 'package:sarmad/core/error/failures.dart';
import 'package:sarmad/core/usecases/usecases.dart';
import 'package:sarmad/feature/post_screen/domain/entities/posts_entities.dart';
import 'package:sarmad/feature/post_screen/domain/repositories/posts_repositories.dart';

class GetUserPostsById implements Usecase<List<PostsEntities>,  Params> {
  final PostsRepositories repository;

  GetUserPostsById({required this.repository});
  @override
  Future<Either<Failures, List<PostsEntities>>> call(Params params) async{
    return await repository.getUserPostsById(params.id);
  }
}

class Params {
  final int id;
  Params({required this.id});
}