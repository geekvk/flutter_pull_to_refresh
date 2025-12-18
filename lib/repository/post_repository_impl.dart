import 'package:pull_to_refresh/datasource/post_remote_datasource.dart';
import 'package:pull_to_refresh/entities/Post.dart';
import 'package:pull_to_refresh/repository/post_repository.dart';

class PostRepositoryImpl  extends PostRepository{
  final PostRemoteDatasource postRemoteDatasource;

  PostRepositoryImpl( {required this.postRemoteDatasource});

  @override
  Future<List<Post>> fetchPosts() async {
    return await postRemoteDatasource.fetchPosts();
  }

}