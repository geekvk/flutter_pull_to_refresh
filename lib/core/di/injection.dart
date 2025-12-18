import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:pull_to_refresh/bloc/post_bloc.dart';
import 'package:pull_to_refresh/datasource/post_remote_datasource.dart';
import 'package:pull_to_refresh/repository/post_repository.dart';
import 'package:pull_to_refresh/repository/post_repository_impl.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async{
  // Register Dio
  sl.registerLazySingleton<Dio>(() => Dio(
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com/posts', // Replace with your API base URL
      connectTimeout: Duration(seconds: 5),
      receiveTimeout: Duration(seconds: 3),
      headers: {
        'Content-Type': 'application/json',
      }
    )
  ));

  // You can register other dependencies here as needed
  sl.registerLazySingleton<PostRemoteDatasource>(() => PostRemoteDatasource(sl()));

  sl.registerLazySingleton<PostRepository>(
          () => PostRepositoryImpl(postRemoteDatasource: sl())
  );

  // BLOC factory - new instance every time
  sl.registerFactory<PostBloc>(
          () => PostBloc(postRepository: sl())
  );
  /*
  // ============== USERS FEATURE ==============

  sl.registerLazySingleton<UserRemoteDatasource>(
        () => UserRemoteDatasource(sl()),
  );

  sl.registerLazySingleton<UserRepository>(
        () => UserRepositoryImpl(userRemoteDatasource: sl()),
  );

  sl.registerFactory<UserBloc>(
        () => UserBloc(repository: sl()),
  );

  // ============== COMMENTS FEATURE ==============
  // ... same pattern

  */
}