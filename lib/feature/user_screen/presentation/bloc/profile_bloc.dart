import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sarmad/core/usecases/usecases.dart';
import 'package:sarmad/feature/user_screen/domain/usecases/get_profiles.dart';
import 'package:sarmad/feature/user_screen/presentation/bloc/profile_event.dart';
import 'package:sarmad/feature/user_screen/presentation/bloc/profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetProfileUseCase _getProfileUseCase;

  ProfileBloc({required GetProfileUseCase getProfileUseCase})
    : _getProfileUseCase = getProfileUseCase,
      super(ProfileInitial()) {
    on<FetchProfileEvent>(_onFetchUsers);
  }

  void _onFetchUsers(
    FetchProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());

    final result = await _getProfileUseCase(NoParams());

    result.fold(
      (failure) => emit(ProfileFailure(failure.message)),
      (users) => emit(ProfileSuccess(users)),
    );
  }
}
