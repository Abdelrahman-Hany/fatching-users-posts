import 'package:fpdart/fpdart.dart';
import 'package:sarmad/core/error/exceptions.dart';
import 'package:sarmad/core/error/failures.dart';
import 'package:sarmad/feature/user_screen/data/datascorces/profile_remote_data_source.dart';
import 'package:sarmad/feature/user_screen/domain/entities/profile.dart';
import 'package:sarmad/feature/user_screen/domain/repositories/profile_repositories.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failures, List<ProfileEntity>>> getUsers() async {
    try {
      final users = await remoteDataSource.getAllUsers();
      return right(users);
    } on ServerException catch (e) {
      return left(Failures(message: e.message));
    } catch (e) {
      return left(Failures(message: "An unexpected error occurred: $e"));
    }
  }
}