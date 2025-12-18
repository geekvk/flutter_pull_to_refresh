import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:pull_to_refresh/entities/Post.dart';
import 'package:pull_to_refresh/model/post_modal.dart';
import 'package:pull_to_refresh/repository/post_repository.dart';
import 'package:pull_to_refresh/repository/post_repository_impl.dart';

part 'post_event.dart';
part 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {

  PostRepository postRepository;

  PostBloc({
    required this.postRepository
}) : super(PostInitialState()) {
    on<FetchPosts>(_onFetchPosts);
    on<RefreshPosts>(_onRefreshPosts);

  }

  Future<void> _onFetchPosts(
      FetchPosts event,
      Emitter<PostState> emit
    ) async{
    emit(PostLoadingState());
    try{
      final posts = await postRepository.fetchPosts();
      emit(PostSuccessState(posts));
    }catch(e){
      emit(PostErrorState(e.toString()));
    }
  }
  Future<void> _onRefreshPosts(
      RefreshPosts event,
      Emitter<PostState> emit
      ) async{
    emit(PostLoadingState());
    try{
      final posts = await postRepository.fetchPosts();
      emit(PostSuccessState(posts));
    }catch(e){
      emit(PostErrorState(e.toString()));
    }
  }
}
