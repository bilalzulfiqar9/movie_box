import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../injection_container.dart' as di;
import '../cubit/search_movies_cubit.dart';
import 'movie_detail_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/utils/constants.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.sl<SearchMoviesCubit>(),
      child: const _SearchScreenContent(),
    );
  }
}

class _SearchScreenContent extends StatelessWidget {
  const _SearchScreenContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                decoration: InputDecoration(
                  hintText: 'TV shows, movies and more',
                  hintStyle: const TextStyle(color: Color(0xFF827D88)),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color(0xFF2E2739),
                  ),
                  filled: true,
                  fillColor: const Color(0xFFEFEFEF),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.close, color: Color(0xFF2E2739)),
                    onPressed: () {
                      context.read<SearchMoviesCubit>().search('');
                      // Also clear text controller if used
                    },
                  ),
                ),
                onChanged: (value) {
                  context.read<SearchMoviesCubit>().search(value);
                },
              ),
              const SizedBox(height: 30),
              BlocBuilder<SearchMoviesCubit, SearchMoviesState>(
                builder: (context, state) {
                  if (state is SearchMoviesInitial) {
                    return _buildCategories();
                  } else if (state is SearchMoviesLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is SearchMoviesError) {
                    return Center(child: Text(state.message));
                  } else if (state is SearchMoviesLoaded) {
                    if (state.movies.isEmpty) {
                      // Show a different UI for no results if needed, or stick to categories
                      return const Center(child: Text('No Results Found'));
                    }
                    return Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Top Results',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2E2739),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            height: 1,
                            color: Colors.grey[300],
                          ), // Divider
                          const SizedBox(height: 20),
                          Expanded(
                            child: ListView.separated(
                              itemCount: state.movies.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 20),
                              itemBuilder: (context, index) {
                                final movie = state.movies[index];
                                return GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => MovieDetailScreen(
                                          movieId: movie.id,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: CachedNetworkImage(
                                          imageUrl:
                                              movie.backdropPath.isNotEmpty
                                              ? '${ApiConstants.imageBaseUrl}${movie.backdropPath}'
                                              : (movie.posterPath.isNotEmpty
                                                    ? '${ApiConstants.imageBaseUrl}${movie.posterPath}'
                                                    : 'https://via.placeholder.com/130x100'),
                                          width: 130, // Landscape
                                          height: 100,
                                          fit: BoxFit.cover,
                                          errorWidget: (_, __, ___) =>
                                              Container(
                                                color: Colors.grey,
                                                width: 130,
                                                height: 100,
                                              ),
                                        ),
                                      ),
                                      const SizedBox(width: 20),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              movie.title,
                                              style: const TextStyle(
                                                fontWeight: FontWeight
                                                    .w600, // Slightly bolder
                                                fontSize: 16,
                                                color: Color(0xFF2E2739),
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              'Fantasy', // Mock Genre as API listing is limited in list view
                                              style: const TextStyle(
                                                color: Color(
                                                  0xFFDBDBDF,
                                                ), // Light grey
                                                fontSize: 14,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Icon(
                                        Icons.more_horiz,
                                        color: Color(0xFF61C3F2),
                                      ), // Blue dots
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    final categories = [
      {
        'name': 'Comedies',
        'img':
            'https://via.placeholder.com/300x200/FF0000/FFFFFF?text=Comedies',
      },
      {
        'name': 'Crime',
        'img': 'https://via.placeholder.com/300x200/000000/FFFFFF?text=Crime',
      },
      {
        'name': 'Family',
        'img': 'https://via.placeholder.com/300x200/00FF00/000000?text=Family',
      },
      {
        'name': 'Documentaries',
        'img': 'https://via.placeholder.com/300x200/0000FF/FFFFFF?text=Docs',
      },
      {
        'name': 'Dramas',
        'img': 'https://via.placeholder.com/300x200/FFA500/FFFFFF?text=Dramas',
      },
      {
        'name': 'Fantasy',
        'img': 'https://via.placeholder.com/300x200/800080/FFFFFF?text=Fantasy',
      },
      {
        'name': 'Holidays',
        'img':
            'https://via.placeholder.com/300x200/FFFF00/000000?text=Holidays',
      },
      {
        'name': 'Horror',
        'img': 'https://via.placeholder.com/300x200/808080/FFFFFF?text=Horror',
      },
      {
        'name': 'Sci-Fi',
        'img': 'https://via.placeholder.com/300x200/008080/FFFFFF?text=Sci-Fi',
      },
      {
        'name': 'Thriller',
        'img':
            'https://via.placeholder.com/300x200/A52A2A/FFFFFF?text=Thriller',
      },
    ];

    return Expanded(
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.6,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: NetworkImage(category['img']!),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.3),
                  BlendMode.darken,
                ),
              ),
            ),
            alignment: Alignment.bottomLeft,
            padding: const EdgeInsets.all(15),
            child: Text(
              category['name']!,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          );
        },
      ),
    );
  }
}
