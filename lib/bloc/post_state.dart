part of 'post_bloc.dart';

abstract class PostState extends Equatable{
  @override
  List<Object?> get props => [];
}

class PostInitialState extends PostState{}
class PostLoadingState extends PostState{}

class PostSuccessState extends PostState{
  final List<Post> posts;
  PostSuccessState(this.posts);
  @override
  List<Object?> get props => [posts];
}

class PostErrorState extends PostState{
  final String errorMessage;
  PostErrorState(this.errorMessage);
  @override
  List<Object?> get props => [errorMessage];
}
