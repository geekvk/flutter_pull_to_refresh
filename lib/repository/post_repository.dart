

import 'package:pull_to_refresh/entities/Post.dart';

abstract class PostRepository {
  Future<List<Post>> fetchPosts();
}