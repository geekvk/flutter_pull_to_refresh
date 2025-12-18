import 'package:dio/dio.dart';
import 'package:pull_to_refresh/model/post_modal.dart';

class PostRemoteDatasource {
  final Dio dio;
  PostRemoteDatasource(this.dio);

  Future<List<PostModel>> fetchPosts() async{
    try{
      final response = await dio.get('https://jsonplaceholder.typicode.com/posts');
      final List<PostModel> data = (response.data as List)
      .map((e) => PostModel.fromJson(e))
      .toList();
      return data;
      
    }on DioException catch(e){
      throw Exception('Failed to load posts: ${e.message}');
    }
  }
}