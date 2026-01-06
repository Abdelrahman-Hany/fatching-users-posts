import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sarmad/core/common/widgets/error_widget.dart';
import 'package:sarmad/feature/post_screen/presentation/pages/user_posts_page.dart';
import 'package:sarmad/feature/user_screen/presentation/bloc/profile_bloc.dart';
import 'package:sarmad/feature/user_screen/presentation/bloc/profile_event.dart';
import 'package:sarmad/feature/user_screen/presentation/bloc/profile_state.dart';
import 'package:sarmad/feature/user_screen/presentation/widgets/profile_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(FetchProfileEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Directory'),
      ),
      body: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          if (state is ProfileLoading) {
            return const Center(child: CircularProgressIndicator.adaptive());
          } else if (state is ProfileSuccess) {
            return ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 16),
              itemCount: state.profiles.length,
              itemBuilder: (context, index) {
                final user = state.profiles[index];
                return ProfileCard(
                  profile: user,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => UserPostsPage(profileId: user.id, userName: user.name),
                      ),
                    );
                  },
                );
              },
            );
          } else if (state is ProfileFailure) {
            return FailureWidget(message: state.message);
          }
          return const Center(child: Text('Initialize to load users'));
        },
      ),
    );
  }
}