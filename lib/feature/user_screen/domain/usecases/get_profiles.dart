import 'package:fpdart/fpdart.dart';
import 'package:sarmad/core/error/failures.dart';
import 'package:sarmad/core/usecases/usecases.dart';
import 'package:sarmad/feature/user_screen/domain/entities/profile.dart';
import 'package:sarmad/feature/user_screen/domain/repositories/profile_repositories.dart';

class GetProfileUseCase implements Usecase<List<ProfileEntity>, NoParams> {
  final ProfileRepository repository;

  GetProfileUseCase({required this.repository});

  @override
  Future<Either<Failures, List<ProfileEntity>>> call(NoParams params) async {
    return await repository.getUsers();
  }
}
