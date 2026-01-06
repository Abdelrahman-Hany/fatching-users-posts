import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:sarmad/core/usecases/usecases.dart';
import 'package:sarmad/feature/post_screen/domain/entities/posts_entities.dart';
import 'package:sarmad/feature/post_screen/domain/usecases/get_posts.dart';
import 'package:sarmad/feature/post_screen/domain/usecases/get_user_posts.dart';

part 'posts_event.dart';
part 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState> {
  final GetUsersPosts _getUsersPosts;
  final GetUserPostsById _getUserPostsById;
  PostsBloc({required GetUsersPosts getUsersPosts, required GetUserPostsById getUserPostsById}) : _getUsersPosts = getUsersPosts, _getUserPostsById = getUserPostsById, super(PostsInitial()) {
    on<GetPostsEvent>(_onGetPosts);
    on<GetPostsByIdEvent>(_onGetPostsById);
}

    void _onGetPosts(
      GetPostsEvent event,
      Emitter<PostsState> emit,
    ) async{
      emit(PostsLoading());

      final result = await _getUsersPosts(NoParams());
      result.fold(
        (onLeft) {
          emit(PostsFailure(onLeft.message));
        },
        (onRight) {
          emit(PostsSuccess(onRight));
      },);
    }

    void _onGetPostsById(
      GetPostsByIdEvent event,
      Emitter<PostsState> emit,
    ) async{
      emit(PostsLoading());

      final result = await _getUserPostsById(Params(id: event.id));
      result.fold(
        (onLeft) {
          emit(PostsFailure(onLeft.message));
        },
        (onRight) {
          emit(PostsSuccess(onRight));
      },);
    }
  }
