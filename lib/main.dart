import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_box/cubits/upcoming_movies_cubit.dart';
import 'package:movie_box/utils/theme/app_theme.dart';
import 'package:movie_box/views/screens/movie_list_screen.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => di.sl<UpcomingMoviesCubit>()..loadUpcomingMovies(),
        ),
      ],
      child: MaterialApp(
        title: 'Movie Box',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const MovieListScreen(),
      ),
    );
  }
}
