import 'package:sarmad/feature/user_screen/domain/entities/profile.dart';

sealed class ProfileState {}

final class ProfileInitial extends ProfileState {}

final class ProfileLoading extends ProfileState {}

final class ProfileSuccess extends ProfileState {
  final List<ProfileEntity> profiles;
  ProfileSuccess(this.profiles);
}

final class ProfileFailure extends ProfileState {
  final String message;
  ProfileFailure(this.message);
}
