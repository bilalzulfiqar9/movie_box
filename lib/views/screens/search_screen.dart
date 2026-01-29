import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:movie_box/gen/colors.gen.dart';
import 'package:movie_box/injection_container.dart' as di;
import 'package:movie_box/cubits/search_movies_cubit.dart';
import 'movie_detail_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:movie_box/utils/constants/api_constants.dart';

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
      backgroundColor: ColorName.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                decoration: InputDecoration(
                  hintText: 'TV shows, movies and more',
                  hintStyle: const TextStyle(color: ColorName.grey),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: ColorName.primaryDark,
                  ),
                  filled: true,
                  fillColor: const Color(0xFFEFEFEF),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.close, color: ColorName.primaryDark),
                    onPressed: () {
                      context.read<SearchMoviesCubit>().search('');
                      FocusManager.instance.primaryFocus?.unfocus();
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
                      return const Center(child: Text('No Results Found'));
                    }
                    return Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Top Results',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: ColorName.primaryDark,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(height: 1, color: Colors.grey[300]),
                          const SizedBox(height: 20),
                          Expanded(
                            child: ListView.separated(
                              itemCount: state.movies.length,
                              separatorBuilder: (_, _) =>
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
                                          width: 130,
                                          height: 100,
                                          fit: BoxFit.cover,
                                          errorWidget: (_, _, _) => Container(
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
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16,
                                                color: ColorName.primaryDark,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            const Text(
                                              'Fantasy',
                                              style: TextStyle(
                                                color: ColorName.lightGrey,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Icon(
                                        Icons.more_horiz,
                                        color: ColorName.blue,
                                      ),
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
            'https://image.tmdb.org/t/p/w500/tyjXXlexbNZQ0ZT1KEJSlQtBirqc.jpg', // Greenland 2 (Placeholder)
      },
      {
        'name': 'Crime',
        'img':
            'https://image.tmdb.org/t/p/w500/7dQTiLcUKw8chDiLj8TgPXxRuED.jpg', // Sinners
      },
      {
        'name': 'Family',
        'img':
            'https://image.tmdb.org/t/p/w500/vMxOmgmBGegjVObjlb8ugsjGgkD.jpg', // The Tank
      },
      {
        'name': 'Documentaries',
        'img':
            'https://image.tmdb.org/t/p/w500/uiSaYXR0jLLWma0EPA1tcBhX6wT.jpg', // From the Ashes
      },
      {
        'name': 'Dramas',
        'img':
            'https://image.tmdb.org/t/p/w500/uHavtqbnMDcwqVK9Y94ZQSWxtCw.jpg', // The Big Fake
      },
      {
        'name': 'Fantasy',
        'img':
            'https://image.tmdb.org/t/p/w500/1RgPyOhN4DRs225BGTlHJqCudII.jpg', // Demon Slayer
      },
      {
        'name': 'Holidays',
        'img':
            'https://image.tmdb.org/t/p/w500/tcheoA2nPATCm2vvXw2hZsnm7nZ.jpg', // IT
      },
      {
        'name': 'Horror',
        'img':
            'https://image.tmdb.org/t/p/w500/iZLqwEwUViJdSkGVjePGhxYzbDb.jpg', // War of the Worlds
      },
      {
        'name': 'Sci-Fi',
        'img':
            'https://image.tmdb.org/t/p/w500/qKWDHofjMHPSEOTLaixkC9ZmjTT.jpg', // Marty Supreme
      },
      {
        'name': 'Thriller',
        'img':
            'https://image.tmdb.org/t/p/w500/7dQTiLcUKw8chDiLj8TgPXxRuED.jpg', // Sinners
      },
    ];

    return Expanded(child: createCategoriesGrid(categories));
  }

  Widget createCategoriesGrid(List<Map<String, String>> categories) {
    return GridView.builder(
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
                Colors.black.withAlpha((0.3 * 255).round()),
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
              color: ColorName.white,
              fontSize: 16,
            ),
          ),
        );
      },
    );
  }
}
