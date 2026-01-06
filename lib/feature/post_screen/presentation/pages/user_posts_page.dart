import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sarmad/core/common/widgets/error_widget.dart';
import 'package:sarmad/feature/post_screen/presentation/bloc/posts_bloc.dart';
import 'package:sarmad/feature/post_screen/presentation/widgets/post_card.dart';

class UserPostsPage extends StatefulWidget {
  final int profileId;
  final String userName;
  const UserPostsPage({super.key, required this.profileId,required this.userName});

  @override
  State<UserPostsPage> createState() => _UserPostsPageState();
}

class _UserPostsPageState extends State<UserPostsPage> {
  @override
  void initState() {
    super.initState();
    context.read<PostsBloc>().add(GetPostsByIdEvent(widget.profileId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.userName} Posts')),
      body: BlocBuilder<PostsBloc, PostsState>(
        builder: (context, state) {
          if (state is PostsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is PostsFailure) {
            return FailureWidget(message: state.message);
          } else if (state is PostsSuccess) {
            return ListView.builder(
              itemCount: state.posts.length,
              itemBuilder: (context, index) => PostCard(post: state.posts[index]),
            );
          }
          return const Center(child: Text('No data available'));
        },
      ),
    );
  }
}