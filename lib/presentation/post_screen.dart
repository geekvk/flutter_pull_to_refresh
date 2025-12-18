import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/bloc/post_bloc.dart';
import 'package:pull_to_refresh/core/di/injection.dart';

class PostScreen extends StatelessWidget {
  const PostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<PostBloc>()..add(FetchPosts()),
      child: Scaffold(
        body: BlocBuilder<PostBloc, PostState>(
          builder: (context, state) {
            if (state is PostInitialState) {
              context.read<PostBloc>().add(FetchPosts());
              return const Center(child: CircularProgressIndicator());
            }
            if (state is PostLoadingState) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is PostSuccessState) {
              return RefreshIndicator(
                onRefresh: () async {
                  context.read<PostBloc>().add(RefreshPosts());
                  // Wait for new state
                  await context
                      .read<PostBloc>()
                      .stream
                      .first;
                },
                child: ListView.builder(
                    itemCount: state.posts.length,
                    itemBuilder: (context, index) {
                      final post = state.posts[index];
                      return ListTile(
                        title: Text(post.title),
                        subtitle: Text(post.body),
                      );
                    }
                ),

              );
            }
            if (state is PostErrorState) {
              return Center(child: Text(state.errorMessage));
            }
            return SizedBox();
          },
        ),
      ),
    );
  }
}
