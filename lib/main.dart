import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sarmad/core/theme/theme.dart';
import 'package:sarmad/dependency_injection.dart';
import 'package:sarmad/feature/main_screen.dart';
import 'package:sarmad/feature/post_screen/presentation/bloc/posts_bloc.dart';
import 'package:sarmad/feature/user_screen/presentation/bloc/profile_bloc.dart';

void main() async {
   WidgetsFlutterBinding.ensureInitialized();
  await init();
runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => serviceLocator<ProfileBloc>()),
        BlocProvider(create: (_) => serviceLocator<PostsBloc>()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightThemeMode,
      home: MainScreen(),
    );
  }
}
