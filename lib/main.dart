import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/bloc/post_bloc.dart';
import 'package:pull_to_refresh/core/di/injection.dart';
import 'package:pull_to_refresh/datasource/post_remote_datasource.dart';
import 'package:pull_to_refresh/presentation/post_screen.dart';
import 'package:pull_to_refresh/repository/post_repository.dart';
import 'package:pull_to_refresh/repository/post_repository_impl.dart';

void main() async{
  // final dio = Dio(BaseOptions(
  //   connectTimeout: Duration(seconds: 5),
  //   receiveTimeout: Duration(seconds: 5),
  // ));
  // final dataSource = PostRemoteDatasource(dio);
  // final repository = PostRepositoryImpl(postRemoteDatasource: dataSource);
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDependencies();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // home: BlocProvider(
      //   create: (context) => PostBloc(postRepository: repository),
      //   child: PostScreen(),
      // )
      home: PostScreen(),
    );
  }
}

