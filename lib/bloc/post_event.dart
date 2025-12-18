part of 'post_bloc.dart';

abstract class PostEvent {}

class FetchPosts extends PostEvent {}
class RefreshPosts extends PostEvent {}
