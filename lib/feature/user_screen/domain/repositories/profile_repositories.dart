import 'package:fpdart/fpdart.dart';
import 'package:sarmad/core/error/failures.dart';
import 'package:sarmad/feature/user_screen/domain/entities/profile.dart';

abstract interface class ProfileRepository {
  Future<Either<Failures, List<ProfileEntity>>> getUsers();
}