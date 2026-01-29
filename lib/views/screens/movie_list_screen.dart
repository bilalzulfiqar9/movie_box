import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_box/gen/colors.gen.dart';

import 'package:movie_box/cubits/upcoming_movies_cubit.dart';
import 'package:movie_box/views/widgets/movie_card.dart';
import 'movie_detail_screen.dart';

import 'search_screen.dart';

class MovieListScreen extends StatefulWidget {
  const MovieListScreen({super.key});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  int _currentIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Watch'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SearchScreen()),
              );
            },
          ),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: Container(
        height: 75,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(27),
            topRight: Radius.circular(27),
          ),
          color: ColorName.primaryDark,
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(27),
            topRight: Radius.circular(27),
          ),
          child: BottomNavigationBar(
            backgroundColor: ColorName.primaryDark,
            selectedItemColor: ColorName.white,
            unselectedItemColor: ColorName.grey,
            type: BottomNavigationBarType.fixed,
            selectedLabelStyle: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.dashboard_outlined),
                activeIcon: Icon(Icons.dashboard),
                label: 'Dashboard',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.play_circle_outline),
                activeIcon: Icon(Icons.play_circle_fill),
                label: 'Watch',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.video_library_outlined),
                activeIcon: Icon(Icons.video_library),
                label: 'Media Library',
              ),
              BottomNavigationBarItem(icon: Icon(Icons.list), label: 'More'),
            ],
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_currentIndex != 1) {
      return Center(
        child: Text(
          'Placeholder for ${_getTabName(_currentIndex)}',
          style: const TextStyle(color: ColorName.white, fontSize: 18),
        ),
      );
    }
    return BlocBuilder<UpcomingMoviesCubit, UpcomingMoviesState>(
      builder: (context, state) {
        if (state is UpcomingMoviesLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is UpcomingMoviesError) {
          return Center(child: Text(state.message));
        } else if (state is UpcomingMoviesLoaded) {
          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: state.movies.length,
            itemBuilder: (context, index) {
              final movie = state.movies[index];
              return MovieCard(
                movie: movie,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MovieDetailScreen(movieId: movie.id),
                    ),
                  );
                },
              );
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  String _getTabName(int index) {
    switch (index) {
      case 0:
        return 'Dashboard';
      case 2:
        return 'Media Library';
      case 3:
        return 'More';
      default:
        return 'Watch';
    }
  }
}
