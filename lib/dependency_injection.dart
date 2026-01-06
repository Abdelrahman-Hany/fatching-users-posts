import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:sarmad/feature/post_screen/data/datascorces/posts_remote_data_source.dart';
import 'package:sarmad/feature/post_screen/data/repositories/posts_repositories.dart';
import 'package:sarmad/feature/post_screen/domain/repositories/posts_repositories.dart';
import 'package:sarmad/feature/post_screen/domain/usecases/get_posts.dart';
import 'package:sarmad/feature/post_screen/domain/usecases/get_user_posts.dart';
import 'package:sarmad/feature/post_screen/presentation/bloc/posts_bloc.dart';
import 'package:sarmad/feature/user_screen/data/datascorces/profile_remote_data_source.dart';
import 'package:sarmad/feature/user_screen/data/repositories/profile_repositories.dart';
import 'package:sarmad/feature/user_screen/domain/repositories/profile_repositories.dart';
import 'package:sarmad/feature/user_screen/domain/usecases/get_profiles.dart';
import 'package:sarmad/feature/user_screen/presentation/bloc/profile_bloc.dart';

final serviceLocator = GetIt.instance;

Future<void> init() async {
  serviceLocator.registerLazySingleton(() => http.Client());
  _initProfile();
  _initPosts();
}

void _initPosts() {

  serviceLocator.registerFactory(
    () => PostsBloc(
     getUsersPosts: serviceLocator(),
     getUserPostsById: serviceLocator(),
     ),
  );

  serviceLocator.registerLazySingleton(
    () => GetUserPostsById(repository: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => GetUsersPosts(repository: serviceLocator()),
  );

  serviceLocator.registerLazySingleton<PostsRepositories>(
    () => PostsRepositoriesImp(remoteDataSource: serviceLocator()),
  );
  serviceLocator.registerLazySingleton<PostsRemoteDataSource>(
    () => PostsRemoteDataSourceImpl(client: serviceLocator()),
  );
}

void _initProfile() {
  serviceLocator.registerFactory(
    () => ProfileBloc(getProfileUseCase: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => GetProfileUseCase(repository: serviceLocator()),
  );

  serviceLocator.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(remoteDataSource: serviceLocator()),
  );

  serviceLocator.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(client: serviceLocator()),
  );
}
